.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
public _ZN4CPed11SetPedStateE9ePedState
public loc_5e4512
public loc_5e452c
public loc_5e456d
.text segment byte public use32 'CODE'
_ZN4CPed11SetPedStateE9ePedState:
push ebx
mov ebx, dword ptr [esp + 8]
cmp ebx, 037h
push esi
mov esi, ecx
je short loc_5e4512
cmp ebx, 036h
jne short loc_5e456d
loc_5e4512:
mov ecx, dword ptr [esi + 0788h]
test ecx, ecx
je short loc_5e452c
push esi
call near ptr _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed
mov dword ptr [esi + 0788h], 0
loc_5e452c:
mov eax, dword ptr [esi + 0474h]
test ah, 020h
je short loc_5e456d
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov ecx, dword ptr [edi + 4]
sar edx, 9
mov eax, edx
shr eax, 01Fh
add edx, eax
movzx eax, byte ptr [ecx + edx*1]
shl edx, 8
add eax, edx
push eax
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
add esp, 8
pop edi
loc_5e456d:
mov dword ptr [esi + 0530h], ebx
pop esi
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
