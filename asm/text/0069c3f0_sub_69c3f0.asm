.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTaskAllocator_870E48__constructor:near
extern _CTaskAllocator_870E48__destructor:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_69c3f0:near
extern sub_69bca0:near
public sub_69c3f0
.text segment byte public use32 'CODE'
sub_69c3f0:
push -1
push offset _eh_handler_69c3f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], 0BB8h
mov byte ptr [ecx + 018h], 1
mov edx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + 4]
push edx
push eax
lea ecx, [esp + 8]
call near ptr _CTaskAllocator_870E48__constructor
mov ecx, dword ptr [esp + 01Ch]
push ecx
lea ecx, [esp + 4]
mov dword ptr [esp + 018h], 0
call near ptr sub_69bca0
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _CTaskAllocator_870E48__destructor
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
