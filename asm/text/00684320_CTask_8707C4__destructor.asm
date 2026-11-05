.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CTaskComplexPartnerD2Ev:near
extern __vt__CTask_8707C4:byte
extern _eh_handler_684320:near
extern sub_4e52a0:near
public CTask_8707C4__destructor
public loc_68435e
.text segment byte public use32 'CODE'
CTask_8707C4__destructor:
push -1
push offset _eh_handler_684320
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset __vt__CTask_8707C4
mov al, byte ptr [esi + 074h]
test al, al
mov dword ptr [esp + 010h], 0
je short loc_68435e
mov al, byte ptr [esi + 076h]
test al, al
je short loc_68435e
call near ptr sub_4e52a0
loc_68435e:
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN19CTaskComplexPartnerD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
