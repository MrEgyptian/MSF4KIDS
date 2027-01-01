#!/bin/env bash
# Ver: 0.1
# By : @MrEgyptian
# GitHub :Github.com/MrEgyptian
# Website : https://www.MrEgyptian.com
# Contact : Me@MrEgyptian.com

# Proudly written in nano :)
r='\x1b[91m' #For red Color
g='\x1b[92m' #For green Color
y='\x1b[93m' #For yellow Color
b='\x1b[94m' #For blue Color
m='\x1b[95m' #For blue Color
RESET='\x1b[0m'
port='4444'  #NetWork Port
banner(){ 
#Defining banner function
banner='ChtbMTs5Mm0gIF9fICBfXyBfX18gX19fG1s5MW0gICAg4paE4paEIBtbOTRtICBfICBfX18gICAgXyAgICAKG1s5Mm0gfCAgXC8gIC8gX198IF9fG1s5MW0gICDiloTiloDiloggG1s5NG18IHwvIChfKV9ffCB8X19fChtbOTJtIHwgfFwvfCBcX18gXCBffBtbOTFtICDilojiloAg4paIIBtbOTRtfCBcJyA8fCAvIF9gIChfLTwKG1s5Mm0gfF98ICB8X3xfX18vX3wgG1s5MW0g4paI4paE4paE4paE4paI4paEG1s5NG18X3xcX1xfXF9fLF8vX18vChtbOTFtICAgICAgICAgICAgICAgICAgICAg4paIIAobWzkzbSAgICAgICAgICAgICBCeTobWzk0bU1yRWd5cHRpYW4KCg=='
echo $banner|base64 -d #Decoding the banner from base64 format
}
proc(){
echo -e "[*] $b $@ $RESET"
}
success(){
echo -e "[+] $g $@ $RESET"
}
update_sources(){
proc 'Updating sources..'
pkg update -y >/dev/null 2>&1
success 'Sources updated.'
}
install_unstable_repo(){
proc 'Installing unstable-repo'
pkg install unstable-repo -y >/dev/null 2>&1
update_sources
success 'Unstable repo installed'
}
install_termux_service(){
proc 'Installing termux-service'
pkg install termux-api -y >/dev/null 2>&1
success 'termux-service installed'
}
install_deps(){
proc 'Installing ruby and build Dependencies'
pkg install -y git autoconf build-essential ncurses-utils make clang libpcap ruby postgresql postgresql-static iconv libxslt  libxml2-utils openssh >/dev/null 2>&1
success 'Dependencies installed'
}
add_pwd_to_path(){
export PATH=$PWD:$PATH
echo "export PATH=$PWD:$PATH" >> ~/.bashrc
}
install_pkg_config(){
pkg install pkg-config binutils -y >/dev/null 2>&1 && gem install pkg-config #p
pkg install gumbo-parser -y >/dev/null 2>&1
}
postgres_fixes(){
mkdir -p $PREFIX/var/lib/postgresql
initdb $PREFIX/var/lib/postgresql

pg_ctl -D /data/data/com.termux/files/usr/var/lib/postgresql -l logfile start
}
msf_exists(){
  while true; do
    read -p "$(echo -e \"\n $b [*] $y Metasploit framework already exists. Do you want to remove it and re-download?  \(y/n\): $g\")" choice
    case "$choice" in 
      y|Y|yes|Yes )
        rm -rf metasploit-framework
        success "Old Metasploit framework removed."
        git clone https://github.com/rapid7/metasploit-framework --depth=1
        return 0
        ;;
      n|N|no|No )
        proc "Keeping existing Metasploit framework."
        return 1
        ;;
      * ) echo "Invalid choice. Please enter 'y' or 'n'.";;
    esac
  done
}
install_msf(){
#Defining Metasploit installer script
update_sources #Updating sources to avoid Errors
#Repos installing
install_unstable_repo #Installing unstable-repo because some pkgs aren't existed in the standard repo
#termux service
install_termux_service #It's optional for postgres and openssh etc (to manage daemons ).
#Build things :)
install_deps #Installing necessary dependencies
proc 'Some configs ^_^'
install_pkg_config #to guide bandler for installing some pkgs
success 'pkg-config installed'
proc 'Getting PostgreSQL ready ...'
postgres_fixes
success 'PostgreSQL is now ready'
proc 'Downloading metasploit..'
if [ -d "metasploit-framework" ]; then
  msf_exists
 else
  git clone https://github.com/rapid7/metasploit-framework --depth=1

fi
cd metasploit-framework
proc 'Installing metasploit framework'
export CPPFLAGS="-I$PREFIX/include/libxml2 -I$PREFIX/include"
export LDFLAGS="-L$PREFIX/lib"
gem install bundler
bundle config set build.nokogiri --use-system-libraries
CPATH="/data/data/com.termux/files/usr/lib/ruby/gems/3.4.0/gems/nokogiri-1.19.7/ext/nokogiri/ports/aarch64-linux-android/libgumbo/1.0.0-nokogiri/include"
export CPATH="/data/data/com.termux/files/usr/lib/ruby/gems/3.4.0/gems/nokogiri-1.19.7/ext/nokogiri/ports/aarch64-linux-android/libgumbo/1.0.0-nokogiri/include"
gem install nokogiri -v 1.19.7 --platform=ruby -- --use-system-libraries
#bundle update
bundle install
success 'Metasploit installed'
proc 'adding MSF to PATH..'
add_pwd_to_path
#./msfdb init
success 'now you should initialize webservice with' $y'./msfdb init'
success 'you can run metasploit using '$y'./msfconsole'
success 'GoodLuck ^_^'
}
options(){
script_opts='Install metasploit\n'
script_opts+='Add to PATH\n'
#script_opts+='Install Extras \n' #not yet available
script_opts+='Exit'
echo -e $y
echo -e $script_opts|cat -n |sed -z 's|\t|'$g'\t|g;s|\n|'$y'\n|g'
read -p "$(echo -e ${b}'choose' ${r}'>'${g})" input #Reading input
case $input in
 1|'install'|'installmsf'|'Install metasploit'|'install metasploit')
 install_msf
 exit
 ;;
 3|'exit'|'Exit'|'Quit'|'q'|'bye')
 echo -e $g 'Bye Bye ^_^'
 exit
 ;;
 2|'add to path'|'Add to path')
 if [ ! -d "metasploit-framework" ]; then
   echo -e $r 'Metasploit framework is not installed yet. Please install it first.'
   return 1
 fi
 cd metasploit-framework/
 add_pwd_to_path
 echo -e $g 'Added '$PWD' to PATH'
 exit 0
 ;;

 *)
 echo -e $r 'Wrong input "'$m$input$r'"'
 ;;
 esac #Esac is the reverse of the word case and its for closing the function
}
banner
while true
 do
   options
 done
