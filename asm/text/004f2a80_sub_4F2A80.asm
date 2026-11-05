.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_859014:byte
public _sub_4F2A80
public loc_4f2a94
public loc_4f2aa8
public loc_4f2aac
.text segment byte public use32 'CODE'
_sub_4F2A80:
mov eax, dword ptr [ecx + 0A0h]
test eax, eax
je short loc_4f2a94
mov dl, byte ptr [ecx + 098h]
test dl, dl
jne short loc_4f2aa8
loc_4f2a94:
mov eax, dword ptr [ecx + 0A4h]
test eax, eax
je short loc_4f2aac
mov dl, byte ptr [ecx + 098h]
test dl, dl
jne short loc_4f2aac
loc_4f2aa8:
fld dword ptr [eax + 014h]
ret
loc_4f2aac:
fld dword ptr ds:[unk_859014]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
