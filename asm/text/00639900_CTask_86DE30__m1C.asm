.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTaskSimpleDie__m1C:near
extern _Z13FindPlayerPedi:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZN6CStats13IncrementStatEtf:near
public CTask_86DE30__m1C
public loc_63994a
public loc_63994e
.text segment byte public use32 'CODE'
CTask_86DE30__m1C:
push esi
mov esi, ecx
mov al, byte ptr [esi + 028h]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
je short loc_63994e
push 036h
mov ecx, edi
call near ptr _ZN4CPed11SetPedStateE9ePedState
mov ecx, dword ptr [edi + 046Ch]
and ecx, 0FFFFFDFFh
push -1
mov dword ptr [edi + 046Ch], ecx
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
jne short loc_63994a
push 03F800000h
push 0AAh
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_63994a:
mov byte ptr [esi + 028h], 0
loc_63994e:
push edi
mov ecx, esi
call near ptr CTaskSimpleDie__m1C
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
