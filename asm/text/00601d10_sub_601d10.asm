.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_601bc0:near
public sub_601d10
public loc_601d3f
.text segment byte public use32 'CODE'
sub_601d10:
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 047Ch]
push edi
mov edi, dword ptr [esp + 010h]
push edi
call near ptr sub_601bc0
test al, al
jne short loc_601d3f
mov ecx, dword ptr [edi + 047Ch]
push esi
call near ptr sub_601bc0
test al, al
jne short loc_601d3f
pop edi
xor eax, eax
pop esi
ret
loc_601d3f:
pop edi
mov eax, 1
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
