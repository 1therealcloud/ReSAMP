.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c9RemoveAllEv:near
extern sub_5a3270:near
public _ZN15ProcObjectMan_c4ExitEv
public loc_5a3ef1
public loc_5a3f04
.text segment byte public use32 'CODE'
_ZN15ProcObjectMan_c4ExitEv:
push ebx
mov ebx, ecx
mov eax, dword ptr [ebx + 4]
push esi
xor esi, esi
test eax, eax
jle short loc_5a3f04
push edi
lea edi, [ebx + 8]
loc_5a3ef1:
mov ecx, edi
call near ptr sub_5a3270
mov eax, dword ptr [ebx + 4]
inc esi
add edi, 048h
cmp esi, eax
jl short loc_5a3ef1
pop edi
loc_5a3f04:
pop esi
lea ecx, [ebx + 04C08h]
pop ebx
jmp near ptr _ZN6List_c9RemoveAllEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
