# ---
# - hosts: mx_users_euc1
#   become: true
#   roles:
#     - infisical-gate425-v1
#     - 0010-common-v5
#     - docker-install
#     - psql-compose-install
#     - menon-mail-install
#     - angie-install-g2