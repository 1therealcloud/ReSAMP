.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f13a0
public loc_5f13b5
public loc_5f13d8
.text segment byte public use32 'CODE'
sub_5f13a0:
mov eax, dword ptr [ecx]
mov edx, dword ptr [esp + 4]
dec eax
cmp edx, eax
jge short loc_5f13d8
push ebx
lea eax, [edx + edx*2]
push esi
lea eax, [ecx + eax*4 + 4]
push edi
loc_5f13b5:
lea esi, [eax + 0Ch]
mov ebx, dword ptr [esi]
mov edi, eax
mov dword ptr [edi], ebx
mov ebx, dword ptr [esi + 4]
mov esi, dword ptr [esi + 8]
mov dword ptr [edi + 4], ebx
mov dword ptr [edi + 8], esi
mov esi, dword ptr [ecx]
inc edx
add eax, 0Ch
dec esi
cmp edx, esi
jl short loc_5f13b5
pop edi
pop esi
pop ebx
loc_5f13d8:
dec dword ptr [ecx]
ret 4
db 090h,090h,090h
.text ends
end
