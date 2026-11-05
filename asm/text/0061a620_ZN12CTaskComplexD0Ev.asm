.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskComplexD2Ev:near
extern _ZN6CPools12ms_pTaskPoolE:byte
public _ZN12CTaskComplexD0Ev
public loc_61a655
public loc_61a657
.text segment byte public use32 'CODE'
_ZN12CTaskComplexD0Ev:
push esi
mov esi, ecx
call near ptr _ZN12CTaskComplexD2Ev
test byte ptr [esp + 8], 1
mov eax, esi
je short loc_61a657
mov ecx, dword ptr ds:[_ZN6CPools12ms_pTaskPoolE]
push ebx
sub eax, dword ptr [ecx]
mov edx, ecx
mov ecx, dword ptr [ecx + 4]
sar eax, 7
mov bl, byte ptr [ecx + eax*1]
add ecx, eax
or bl, 080h
mov byte ptr [ecx], bl
cmp eax, dword ptr [edx + 0Ch]
pop ebx
jge short loc_61a655
mov dword ptr [edx + 0Ch], eax
loc_61a655:
mov eax, esi
loc_61a657:
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
