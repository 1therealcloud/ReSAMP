.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity13GetIsOnScreenEv:near
public _ZN7CEntity9IsVisibleEv
public loc_536bd3
.text segment byte public use32 'CODE'
_ZN7CEntity9IsVisibleEv:
mov eax, dword ptr [ecx + 018h]
test eax, eax
je short loc_536bd3
mov al, byte ptr [ecx + 01Ch]
test al, al
jns short loc_536bd3
jmp near ptr _ZN7CEntity13GetIsOnScreenEv
loc_536bd3:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
