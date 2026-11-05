.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ZoneToPrint:byte
extern _ZN4CHud11m_ZoneStateE:byte
extern _ZN5CGame8currAreaE:byte
public _ZN4CHud11SetZoneNameEPth
public loc_588bca
public loc_588bd3
.text segment byte public use32 'CODE'
_ZN4CHud11SetZoneNameEPth:
mov al, byte ptr [esp + 8]
test al, al
jne short loc_588bca
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
jne short loc_588bd3
mov eax, dword ptr ds:[_ZN4CHud11m_ZoneStateE]
test eax, eax
jne short loc_588bd3
loc_588bca:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[ZoneToPrint], eax
loc_588bd3:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
