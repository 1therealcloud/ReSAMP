.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z:near
extern ?_JumpToContinuation@@YGXPAXPAUEHRegistrationNode@@@Z:near
extern sub_826f9a:near
extern sub_8272b8:near
extern unknown_libname_30:near
public ?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z
public loc_8276fb
public loc_827707
public loc_82770a
public loc_82774c
.text segment byte public use32 'CODE'
?CatchIt@@YAXPAUEHExceptionRecord@@PAUEHRegistrationNode@@PAU_CONTEXT@@PAXPBU_s_FuncInfo@@PBU_s_HandlerType@@PBU_s_CatchableType@@PBU_s_TryBlockMapEntry@@H1E@Z:
push ebp
mov ebp, esp
test ecx, ecx
je short loc_8276fb
push ebx
push dword ptr [ebp + 8]
mov edx, esi
call near ptr ?BuildCatchObject@@YAXPAUEHExceptionRecord@@PAXPBU_s_HandlerType@@PBU_s_CatchableType@@@Z
pop ecx
pop ecx
loc_8276fb:
cmp dword ptr [ebp + 01Ch], 0
push dword ptr [ebp + 8]
jne short loc_827707
push esi
jmp short loc_82770a
loc_827707:
push dword ptr [ebp + 01Ch]
loc_82770a:
call near ptr unknown_libname_30
push dword ptr [edi]
push dword ptr [ebp + 014h]
push dword ptr [ebp + 010h]
push esi
call near ptr sub_826f9a
mov eax, dword ptr [edi + 4]
push 0100h
push dword ptr [ebp + 018h]
inc eax
push dword ptr [ebp + 014h]
mov dword ptr [esi + 8], eax
push dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebx + 0Ch]
push esi
push dword ptr [ebp + 8]
call near ptr sub_8272b8
add esp, 028h
test eax, eax
je short loc_82774c
push esi
push eax
call near ptr ?_JumpToContinuation@@YGXPAXPAUEHRegistrationNode@@@Z
loc_82774c:
pop ebp
ret
.text ends
end
