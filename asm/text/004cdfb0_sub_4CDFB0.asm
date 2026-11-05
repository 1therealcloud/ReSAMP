.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy:near
public _sub_4CDFB0
public loc_4cdfc5
public loc_4cdfdc
public loc_4cdfe9
.text segment byte public use32 'CODE'
_sub_4CDFB0:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
xor ebx, ebx
test eax, eax
jle short loc_4cdfe9
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
xor edi, edi
loc_4cdfc5:
mov eax, dword ptr [esi + 4]
lea ecx, [eax + edi*1]
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
jne short loc_4cdfdc
mov edx, dword ptr [ecx + 010h]
push edx
push ebp
call near ptr _ZN27CAnimBlendStaticAssociation4InitEP7RpClumpP19CAnimBlendHierarchy
loc_4cdfdc:
mov eax, dword ptr [esi + 8]
inc ebx
add edi, 014h
cmp ebx, eax
jl short loc_4cdfc5
pop edi
pop ebp
loc_4cdfe9:
pop esi
pop ebx
ret 4
db 090h,090h
.text ends
end
