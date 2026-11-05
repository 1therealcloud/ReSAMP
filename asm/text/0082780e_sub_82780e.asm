.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z:near
extern ?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z:near
extern ?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z:near
extern ?_ValidateRead@@YAHPBXI@Z:near
extern ?terminate@@YAXXZ:near
extern ___DestructExceptionObject:near
extern __getptd:near
extern sub_82774e:near
extern sub_827adf:near
public sub_82780e
public loc_82782e
public loc_827833
public loc_827897
public loc_8278bc
public loc_8278bf
public loc_827909
public loc_82790c
public loc_827926
public loc_82793b
public loc_82795f
public loc_82796d
public loc_827998
public loc_8279ad
public loc_8279bd
public loc_8279c2
public loc_8279c5
public loc_8279eb
.text segment byte public use32 'CODE'
sub_82780e:
push ebp
mov ebp, esp
sub esp, 024h
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 8]
and byte ptr [ebp - 01Ch], 0
cmp eax, -1
mov dword ptr [ebp - 018h], eax
jl short loc_82782e
mov ecx, dword ptr [ebp + 018h]
cmp eax, dword ptr [ecx + 4]
jl short loc_827833
loc_82782e:
call near ptr sub_827adf
loc_827833:
push ebx
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [ebx], 0E06D7363h
push esi
push edi
jne near ptr loc_8279c5
cmp dword ptr [ebx + 010h], 3
mov edi, 019930520h
jne short loc_8278bf
cmp dword ptr [ebx + 014h], edi
jne short loc_8278bf
cmp dword ptr [ebx + 01Ch], 0
jne short loc_8278bf
call near ptr __getptd
cmp dword ptr [eax + 078h], 0
je near ptr loc_8279bd
call near ptr __getptd
mov esi, dword ptr [eax + 078h]
mov dword ptr [ebp + 8], esi
call near ptr __getptd
mov eax, dword ptr [eax + 07Ch]
push 1
push esi
mov dword ptr [ebp + 010h], eax
mov byte ptr [ebp - 01Ch], 1
call near ptr ?_ValidateRead@@YAHPBXI@Z
test eax, eax
pop ecx
pop ecx
jne short loc_827897
call near ptr sub_827adf
loc_827897:
cmp dword ptr [esi], 0E06D7363h
jne near ptr loc_8279c2
mov eax, dword ptr [ebp + 8]
cmp dword ptr [eax + 010h], 3
jne short loc_8278bc
cmp dword ptr [eax + 014h], edi
jne short loc_8278bc
cmp dword ptr [eax + 01Ch], 0
jne short loc_8278bc
call near ptr sub_827adf
loc_8278bc:
mov ebx, dword ptr [ebp + 8]
loc_8278bf:
cmp dword ptr [ebx], 0E06D7363h
jne near ptr loc_8279c5
cmp dword ptr [ebx + 010h], 3
jne near ptr loc_8279c5
cmp dword ptr [ebx + 014h], edi
jne near ptr loc_8279c5
mov esi, dword ptr [ebp - 018h]
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 8]
push eax
push esi
push dword ptr [ebp + 020h]
push dword ptr [ebp + 018h]
call near ptr ?_GetRangeOfTrysToCheck@@YAPBU_s_TryBlockMapEntry@@PBU_s_FuncInfo@@HHPAI1@Z
mov ecx, dword ptr [ebp - 8]
add esp, 014h
cmp ecx, dword ptr [ebp - 020h]
mov dword ptr [ebp - 4], eax
jae near ptr loc_8279ad
jmp short loc_82790c
loc_827909:
mov esi, dword ptr [ebp - 018h]
loc_82790c:
cmp dword ptr [eax], esi
jg near ptr loc_827998
cmp esi, dword ptr [eax + 4]
jg short loc_827998
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
mov esi, dword ptr [eax + 010h]
mov dword ptr [ebp - 014h], ecx
jle short loc_827998
loc_827926:
mov ecx, dword ptr [ebx + 01Ch]
mov ecx, dword ptr [ecx + 0Ch]
lea edx, [ecx + 4]
mov ecx, dword ptr [ecx]
test ecx, ecx
mov dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 010h], ecx
jle short loc_82795f
loc_82793b:
mov eax, dword ptr [ebp - 0Ch]
mov edi, dword ptr [eax]
push dword ptr [ebx + 01Ch]
mov dword ptr [ebp - 024h], edi
call near ptr ?TypeMatch@@YAHPBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_ThrowInfo@@@Z
test eax, eax
pop ecx
jne short loc_82796d
dec dword ptr [ebp - 010h]
add dword ptr [ebp - 0Ch], 4
cmp dword ptr [ebp - 010h], eax
jg short loc_82793b
mov eax, dword ptr [ebp - 4]
loc_82795f:
dec dword ptr [ebp - 014h]
add esi, 010h
cmp dword ptr [ebp - 014h], 0
jg short loc_827926
jmp short loc_827998
loc_82796d:
push dword ptr [ebp - 01Ch]
mov edi, dword ptr [ebp - 4]
push dword ptr [ebp + 024h]
mov ecx, dword ptr [ebp - 024h]
push dword ptr [ebp + 020h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push ebx
mov ebx, esi
mov esi, dword ptr [ebp + 0Ch]
call near ptr ?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z
mov ebx, dword ptr [ebp + 8]
add esp, 01Ch
mov eax, edi
loc_827998:
inc dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 8]
add eax, 014h
cmp ecx, dword ptr [ebp - 020h]
mov dword ptr [ebp - 4], eax
jb near ptr loc_827909
loc_8279ad:
cmp byte ptr [ebp + 01Ch], 0
je short loc_8279bd
push 1
push ebx
call near ptr ___DestructExceptionObject
pop ecx
pop ecx
loc_8279bd:
pop edi
pop esi
pop ebx
leave
ret
loc_8279c2:
mov ebx, dword ptr [ebp + 8]
loc_8279c5:
cmp byte ptr [ebp + 01Ch], 0
jne short loc_8279eb
push dword ptr [ebp + 024h]
push dword ptr [ebp + 020h]
push dword ptr [ebp - 018h]
push dword ptr [ebp + 018h]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push ebx
call near ptr sub_82774e
add esp, 020h
jmp short loc_8279bd
loc_8279eb:
jmp near ptr ?terminate@@YAXXZ
.text ends
end
