#!/bin/bash
# 4.3 Permissions and user/group information
# Usage: ./03_permissions.sh          permissions and user information
#        ./03_permissions.sh admin    also create and remove a test user (sudo)

PROJECT="$(cd "$(dirname "$0")/.." && pwd)"
LAB="$PROJECT/test_area/perm_lab"     # only files in here are changed

# show FILE: print permissions as letters and as a number
show() {
    stat -c "%A  %a  %n" "$1"
}

mkdir -p "$LAB/shared" && cd "$LAB" || exit 1
echo "secret text" > private.txt
printf '#!/bin/bash\necho "Hello, I am running"\n' > hello.sh

echo "r = read (4), w = write (2), x = execute (1)"
echo "The order is: owner, group, others. Example: 640 = rw- r-- ---"

echo
echo "== 1. chmod with numbers =="
chmod 644 private.txt; show private.txt
chmod 640 private.txt; show private.txt
chmod 600 private.txt; show private.txt

echo
echo "== 2. chmod with letters =="
chmod 644 hello.sh; show hello.sh
echo "Trying to run it without execute permission:"
./hello.sh || echo "Failed with exit status $?"
chmod u+x hello.sh; show hello.sh
echo "Trying again after chmod u+x:"
./hello.sh

echo
echo "== 3. Directory permissions =="
chmod 750 shared; show shared

echo
echo "== 4. User and group information =="
echo "User:   $(whoami)"
echo "IDs:    $(id)"
echo "Groups: $(groups)"
echo "Record: $(getent passwd "$(whoami)")"

# Administration part: only when asked for, and only on our own test names
if [ "$1" = "admin" ]; then
    TEST_USER="osp_testuser"
    TEST_GROUP="osp_testgroup"
    echo
    echo "== 5. User and group administration (sudo) =="
    if getent passwd "$TEST_USER" > /dev/null || getent group "$TEST_GROUP" > /dev/null; then
        echo "The test user or group already exists, stopping."
        exit 1
    fi
    sudo groupadd "$TEST_GROUP" || exit 1
    echo "Created group $TEST_GROUP"
    sudo useradd -M -s /usr/sbin/nologin -G "$TEST_GROUP" "$TEST_USER" && echo "Created user $TEST_USER"
    id "$TEST_USER"
    sudo userdel "$TEST_USER" && echo "Removed user $TEST_USER"
    sudo groupdel "$TEST_GROUP" && echo "Removed group $TEST_GROUP"
fi
