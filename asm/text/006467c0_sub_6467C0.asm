.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
extern fZero:byte
public _sub_6467C0
public loc_6467ce
public loc_6467df
.text segment byte public use32 'CODE'
_sub_6467C0:
mov al, byte ptr [ecx + 8]
test al, al
je short loc_6467ce
fld dword ptr ds:[fOne]
ret
loc_6467ce:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_6467df
fld dword ptr [eax + 020h]
mov eax, dword ptr [eax + 014h]
fdiv dword ptr [eax + 010h]
ret
loc_6467df:
fld dword ptr ds:[fZero]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
