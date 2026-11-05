.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_600600:near
public sub_6044c0
.text segment byte public use32 'CODE'
sub_6044c0:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
push eax
mov eax, dword ptr [esp + 010h]
push edx
mov edx, dword ptr [esp + 0Ch]
imul edx, edx, 029h
push eax
mov eax, dword ptr [esp + 014h]
mov eax, dword ptr [ecx + eax*4 + 0C034h]
add eax, edx
imul eax, eax, 03Ch
lea ecx, [eax + ecx*1 + 4]
call near ptr sub_600600
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
