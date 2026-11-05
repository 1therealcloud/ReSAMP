.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CTaskSimpleInAirC2Ebbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_67cc30:near
public _ZN24CTaskComplexInAirAndLand18CreateFirstSubTaskEP4CPed
public loc_67cc90
.text segment byte public use32 'CODE'
_ZN24CTaskComplexInAirAndLand18CreateFirstSubTaskEP4CPed:
push -1
push offset _eh_handler_67cc30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
push 03Ch
mov esi, ecx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 4], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_67cc90
mov cl, byte ptr [esi + 0Dh]
mov dl, byte ptr [esi + 0Ch]
test cl, cl
setne cl
test dl, dl
setne dl
push 0
push ecx
mov ecx, eax
push edx
call near ptr _ZN16CTaskSimpleInAirC2Ebbb
pop esi
mov ecx, dword ptr [esp + 4]
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
loc_67cc90:
mov ecx, dword ptr [esp + 8]
xor eax, eax
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
