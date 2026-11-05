.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3f60:near
public sub_4f4170
public loc_4f4190
.text segment byte public use32 'CODE'
sub_4f4170:
mov edx, dword ptr [esp + 4]
push esi
mov esi, ecx
mov eax, edx
push edi
mov dword ptr [esi + 018h], 0Fh
mov dword ptr [esi + 014h], 0
mov byte ptr [esi + 4], 0
lea edi, [eax + 1]
nop
loc_4f4190:
mov cl, byte ptr [eax]
inc eax
test cl, cl
jne short loc_4f4190
sub eax, edi
push eax
push edx
mov ecx, esi
call near ptr sub_4f3f60
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
