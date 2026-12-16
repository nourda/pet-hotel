#this is hotel.sh file
#second line
read -s -p "Temporary password for new staff: " PW; echo

# Night guard: walks around at night and checks everything is in place
az ad user create --display-name "Nora Nightguard" --user-principal-name nora@$DOMAIN \
  --password "$PW" --force-change-password-next-sign-in true -o table
az role assignment create --assignee nora@$DOMAIN --role Reader --scope $FLOOR -o table