.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_620C30:near
public CTask_86D868__m20
public loc_625c34
public loc_625c4f
public loc_625c5d
.text segment byte public use32 'CODE'
CTask_86D868__m20:
push esi
mov esi, ecx
mov al, byte ptr [esi + 0Dh]
push edi
xor edi, edi
test al, al
je short loc_625c34
pop edi
xor eax, eax
pop esi
ret 4
loc_625c34:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
sub eax, 0C8h
je short loc_625c4f
sub eax, 8
je short loc_625c4f
sub eax, 0320h
jne short loc_625c5d
loc_625c4f:
push 0516h
mov ecx, esi
call near ptr _sub_620C30
mov edi, eax
loc_625c5d:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
