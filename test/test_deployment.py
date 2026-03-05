# Test script: Authenticate with Cognito, Calls /greet and /dispatch endpoints in 
# both regions, prints responses and latency, checks region correctness

import os
import time
import json
import requests
import concurrent.futures
from getpass import getpass

# Environment variables for Cognito and API endpoints
COGNITO_POOL_ID = os.environ.get("COGNITO_POOL_ID")
COGNITO_CLIENT_ID = os.environ.get("COGNITO_CLIENT_ID")
EMAIL = os.environ.get("EMAIL")
PASSWORD = os.environ.get("PASSWORD")
API_URLS = {
    "us-east-1": os.environ.get("API_URL_US_EAST_1"),
    "eu-west-1": os.environ.get("API_URL_EU_WEST_1")
}

def get_jwt(pool_id, client_id, username, password):
    """Authenticate with Cognito and return a JWT token."""
    import boto3
    client = boto3.client("cognito-idp", region_name="us-east-1")
    try:
        resp = client.initiate_auth(
            AuthFlow="USER_PASSWORD_AUTH",
            AuthParameters={"USERNAME": username, "PASSWORD": password},
            ClientId=client_id
        )
        return resp["AuthenticationResult"]["IdToken"]
    except Exception as e:
        print(f"Cognito authentication failed: {e}")
        exit(1)

def call_api(region, endpoint, jwt):
    """Call the API Gateway endpoint with JWT and print response/latency."""
    url = f"{API_URLS.get(region)}{endpoint}"
    if not url or not jwt:
        print(f"Missing API URL or JWT for region {region}")
        return None
    headers = {"Authorization": f"Bearer {jwt}"}
    start = time.time()
    try:
        resp = requests.post(url, headers=headers)
        latency = time.time() - start
        try:
            body = resp.json()
        except Exception:
            body = resp.text
        print(f"[{region}] {endpoint} -> {resp.status_code} {body} (latency: {latency:.2f}s)")
        if resp.status_code != 200:
            print(f"API call failed for {region} {endpoint}: {resp.status_code}")
        # Assert the region in the response matches the request
        if isinstance(body, dict) and body.get("region") != region:
            print(f"Region mismatch: {body}")
        return latency
    except Exception as e:
        print(f"API call error for {region} {endpoint}: {e}")
        return None

def main():
    # Check required environment variables
    missing = [k for k, v in {"COGNITO_POOL_ID": COGNITO_POOL_ID, "COGNITO_CLIENT_ID": COGNITO_CLIENT_ID, "EMAIL": EMAIL}.items() if not v]
    missing += [k for k, v in API_URLS.items() if not v]
    if missing:
        print(f"Missing required environment variables: {', '.join(missing)}")
        exit(1)
    # Prompt for password if not set in environment
    if not PASSWORD:
        print("Enter password for test Cognito user:")
        password = getpass()
    else:
        password = PASSWORD
    # Get JWT token
    jwt = get_jwt(COGNITO_POOL_ID, COGNITO_CLIENT_ID, EMAIL, password)
    # Call /greet and /dispatch concurrently in both regions
    with concurrent.futures.ThreadPoolExecutor() as executor:
        greet_futures = [executor.submit(call_api, r, "/greet", jwt) for r in API_URLS]
        dispatch_futures = [executor.submit(call_api, r, "/dispatch", jwt) for r in API_URLS]
        for f in greet_futures + dispatch_futures:
            f.result()

if __name__ == "__main__":
    main()
