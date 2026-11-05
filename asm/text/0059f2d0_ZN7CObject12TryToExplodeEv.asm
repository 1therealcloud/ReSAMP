.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CObject7ExplodeEv:near
public _ZN7CObject12TryToExplodeEv
public loc_59f2f8
.text segment byte public use32 'CODE'
_ZN7CObject12TryToExplodeEv:
mov eax, dword ptr [ecx + 0160h]
mov dl, byte ptr [eax + 01Fh]
test dl, dl
je short loc_59f2f8
mov eax, dword ptr [ecx + 0140h]
test al, 040h
jne short loc_59f2f8
or eax, 040h
mov dword ptr [ecx + 0140h], eax
call near ptr _ZN7CObject7ExplodeEv
mov al, 1
ret
loc_59f2f8:
xor al, al
ret
db 090h,090h,090h,090h,090h
.text ends
end
