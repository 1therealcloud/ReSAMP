.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV15CTaskSimpleGoTo:byte
extern _ZTV20CTaskSimpleGoToPoint:byte
public _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
.text segment byte public use32 'CODE'
_ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:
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
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esi + 01Ch]
mov dl, byte ptr [esi + 020h]
and cl, 0C0h
mov byte ptr [esi + 01Ch], cl
mov cl, byte ptr [esp + 018h]
mov dword ptr [esi + 018h], eax
mov al, byte ptr [esp + 014h]
and cl, 1
shl cl, 3
and dl, 0E0h
and al, 1
or cl, dl
or cl, al
mov dword ptr [esi], offset _ZTV20CTaskSimpleGoToPoint
mov byte ptr [esi + 020h], cl
mov eax, esi
pop esi
ret 014h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
