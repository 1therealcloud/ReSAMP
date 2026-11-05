.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV15CTaskSimpleGoTo:byte
public _ZN15CTaskSimpleGoToC2EiRK7CVectorf
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleGoToC2EiRK7CVectorf:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], eax
mov dword ptr [esi], offset _ZTV15CTaskSimpleGoTo
mov eax, dword ptr [edx]
lea ecx, [esi + 0Ch]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [edx + 8]
mov dword ptr [esi + 018h], eax
and byte ptr [esi + 01Ch], 0C0h
mov eax, esi
mov dword ptr [ecx + 8], edx
pop esi
ret 0Ch
db 090h,090h,090h
.text ends
end
