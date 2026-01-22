sed ld Shell_Userlist.csv | while IFS= read -r id first_name last_name password role

do user=$first_name$last_name

if id -u "$user" >/dev/null 2>&1; then
echo "$user already exists"
continue
fi

useradd -m -s /bin/bash $user
echo $password | passwd $user --stdin
echo "$user added"

if [ "$role" = "Admin" ]; then
usermod -aG sudo "$user"
echo "$user is now admin"
fi

echo "created $user as $role"

done
