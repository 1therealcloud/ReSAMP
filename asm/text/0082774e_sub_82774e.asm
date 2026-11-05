.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z:near
extern ?_CallSETranslator@@YAHPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAX2PBU_s_FuncInfo@@H1@Z:near
extern ?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z:near
extern __getptd:near
public sub_82774e
public loc_82778d
public loc_8277b3
public loc_8277d4
public loc_8277fb
public loc_82780a
public loc_82780b
.text segment byte public use32 'CODE'
sub_82774e:
push ebp
mov ebp, esp
push ecx
push ecx
push esi
mov esi, dword ptr [ebp + 8]
cmp dword ptr [esi], 080000003h
je near ptr loc_82780b
call near ptr __getptd
cmp dword ptr [eax + 074h], 0
je short loc_82778d
push dword ptr [ebp + 024h]
push dword ptr [ebp + 020h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push esi
call near ptr ?_CallSETranslator@@YAHPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAX2PBU_s_FuncInfo@@H1@Z
add esp, 01Ch
test eax, eax
jne short loc_82780b
loc_82778d:
mov esi, dword ptr [ebp + 01Ch]
push edi
lea eax, [ebp - 8]
push eax
lea eax, [ebp - 4]
push eax
push esi
push dword ptr [ebp + 020h]
push dword ptr [ebp + 018h]
call near ptr ?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z
mov edi, eax
mov eax, dword ptr [ebp - 4]
add esp, 014h
cmp eax, dword ptr [ebp - 8]
jae short loc_82780a
push ebx
loc_8277b3:
cmp esi, dword ptr [edi]
jl short loc_8277fb
cmp esi, dword ptr [edi + 4]
jg short loc_8277fb
mov eax, dword ptr [edi + 0Ch]
mov ecx, dword ptr [edi + 010h]
shl eax, 4
add eax, ecx
mov ecx, dword ptr [eax - 0Ch]
test ecx, ecx
je short loc_8277d4
cmp byte ptr [ecx + 8], 0
jne short loc_8277fb
loc_8277d4:
mov esi, dword ptr [ebp + 0Ch]
push 1
push dword ptr [ebp + 024h]
lea ebx, [eax - 010h]
push dword ptr [ebp + 020h]
xor ecx, ecx
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 8]
call near ptr ?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z
mov esi, dword ptr [ebp + 01Ch]
add esp, 01Ch
loc_8277fb:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add edi, 014h
cmp eax, dword ptr [ebp - 8]
jb short loc_8277b3
pop ebx
loc_82780a:
pop edi
loc_82780b:
pop esi
leave
ret
.text ends
end
