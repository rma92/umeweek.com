# pkg_add unzip
# run as user (doas su user)
rm /var/www/htdocs/umeweek.com/*
rm /var/www/htdocs/umeweek.com/v/*
cd /var/www/htdocs/umeweek.com
ftp https://github.com/rma92/umeweek.com/archive/refs/heads/master.zip
unzip master.zip
rm master.zip

cd /var/www/htdocs/umeweek.com/umeweek.com-master/
mv * /var/www/htdocs/umeweek.com
cd /var/www/htdocs/umeweek.com
rm -rf /var/www/htdocs/umeweek.com/umweek.com-master

cd /cfg/var/www/htdocs/umeweek.com
rm *
cd /var/www/htdocs/umeweek.com
rm -rf /var/www/htdocs/umeweek.com/v
rm -rf /var/www/htdocs/umeweek.com/unused-assets

# copy to permanent drive
rm -rf /cfg/var/www/htdocs/umeweek.com
cp -r /var/www/htdocs/umeweek.com/ /cfg/var/www/htdocs/umeweek.com


