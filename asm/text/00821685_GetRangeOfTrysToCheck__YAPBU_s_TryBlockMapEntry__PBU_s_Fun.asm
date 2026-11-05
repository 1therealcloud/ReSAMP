.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_827adf:near
public ?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z
public loc_8216a3
public loc_8216ad
public loc_8216c1
public loc_8216c6
public loc_8216d2
public loc_8216db
public loc_8216ef
public loc_8216f4
.text segment byte public use32 'CODE'
?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z:
push ebp
mov ebp, esp
push ecx
cmp dword ptr [ebp + 0Ch], 0
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [edi + 0Ch]
mov ebx, dword ptr [edi + 010h]
mov eax, esi
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp + 8], esi
jl short loc_8216db
loc_8216a3:
cmp esi, -1
jne short loc_8216ad
call near ptr sub_827adf
loc_8216ad:
mov ecx, dword ptr [ebp + 010h]
dec esi
lea eax, [esi + esi*4]
lea eax, [ebx + eax*4]
cmp dword ptr [eax + 4], ecx
jge short loc_8216c1
cmp ecx, dword ptr [eax + 8]
jle short loc_8216c6
loc_8216c1:
cmp esi, -1
jne short loc_8216d2
loc_8216c6:
mov eax, dword ptr [ebp + 8]
dec dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp + 8], esi
loc_8216d2:
cmp dword ptr [ebp + 0Ch], 0
jge short loc_8216a3
mov eax, dword ptr [ebp - 4]
loc_8216db:
mov ecx, dword ptr [ebp + 014h]
inc esi
mov dword ptr [ecx], esi
mov ecx, dword ptr [ebp + 018h]
mov dword ptr [ecx], eax
cmp eax, dword ptr [edi + 0Ch]
ja short loc_8216ef
cmp esi, eax
jbe short loc_8216f4
loc_8216ef:
call near ptr sub_827adf
loc_8216f4:
pop edi
lea eax, [esi + esi*4]
pop esi
lea eax, [ebx + eax*4]
pop ebx
leave
ret
.text ends
end
