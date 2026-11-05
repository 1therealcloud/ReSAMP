.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_5EAF60:near
public _sub_5EB5F0
public loc_5eb602
public loc_5eb60a
public loc_5eb615
public loc_5eb625
public loc_5eb62b
.text segment byte public use32 'CODE'
_sub_5EB5F0:
push ebx
mov ebx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ebx + 4]
test eax, eax
push esi
push edi
jne short loc_5eb602
xor edi, edi
jmp short loc_5eb60a
loc_5eb602:
mov edi, dword ptr [ebx + 8]
sub edi, eax
sar edi, 2
loc_5eb60a:
xor esi, esi
test edi, edi
jle short loc_5eb62b
push ebp
mov ebp, dword ptr [esp + 014h]
loc_5eb615:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [eax + esi*4]
cmp dword ptr [ecx + 4], ebp
jne short loc_5eb625
call near ptr _sub_5EAF60
loc_5eb625:
inc esi
cmp esi, edi
jl short loc_5eb615
pop ebp
loc_5eb62b:
pop edi
pop esi
xor al, al
pop ebx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
