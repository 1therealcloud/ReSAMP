.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_b7ce48:byte
public _Z17FindPlayerVehicleib
public loc_56e0df
public loc_56e10c
public loc_56e113
public loc_56e115
.text segment byte public use32 'CODE'
_Z17FindPlayerVehicleib:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_56e0df
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
loc_56e0df:
imul eax, eax, 0190h
mov ecx, dword ptr [eax + _ZN6CWorld7PlayersE]
test ecx, ecx
je short loc_56e113
mov edx, dword ptr [ecx + 046Ch]
test dh, 1
je short loc_56e113
mov dl, byte ptr [esp + 8]
test dl, dl
je short loc_56e10c
mov eax, dword ptr [eax + unk_b7ce48]
test eax, eax
jne short loc_56e115
loc_56e10c:
mov eax, dword ptr [ecx + 058Ch]
ret
loc_56e113:
xor eax, eax
loc_56e115:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
