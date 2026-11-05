.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed12SetMoveStateE10eMoveState:near
extern sub_667ca0:near
public CTask_86F964__m18
.text segment byte public use32 'CODE'
CTask_86F964__m18:
push esi
mov esi, dword ptr [esp + 8]
push edi
push esi
mov edi, ecx
call near ptr sub_667ca0
push 1
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 05Ch]
mov ecx, dword ptr [edi + 8]
push ecx
mov ecx, esi
call near ptr _ZN4CPed12SetMoveStateE10eMoveState
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 05Ch]
pop edi
mov al, 1
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
