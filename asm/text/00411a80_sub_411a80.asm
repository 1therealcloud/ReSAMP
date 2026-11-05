.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixS1_:near
extern _eh_handler_411a80:near
public sub_411a80
.text segment byte public use32 'CODE'
sub_411a80:
push -1
push offset _eh_handler_411a80
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 048h
mov eax, dword ptr [esp + 058h]
push esi
mov esi, ecx
push eax
lea ecx, [esp + 8]
push esi
push ecx
call near ptr _ZmlRK7CMatrixS1_
add esp, 0Ch
push eax
mov ecx, esi
mov dword ptr [esp + 058h], 0
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 4]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 04Ch]
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 054h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
