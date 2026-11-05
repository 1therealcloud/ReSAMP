.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c9a6f8:byte
public sub_80a830
public loc_80a861
.text segment byte public use32 'CODE'
sub_80a830:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9a6f8]
push 030412h
mov edx, dword ptr [ecx + eax*1]
push edx
call dword ptr [eax + 0144h]
mov edx, eax
add esp, 8
test edx, edx
je short loc_80a861
push edi
mov ecx, 8
xor eax, eax
mov edi, edx
rep stosd
stosb
pop edi
loc_80a861:
mov eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
