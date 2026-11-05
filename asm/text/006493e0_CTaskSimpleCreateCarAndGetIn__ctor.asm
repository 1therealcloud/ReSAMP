.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZTV28CTaskSimpleCreateCarAndGetIn:byte
public CTaskSimpleCreateCarAndGetIn__ctor
.text segment byte public use32 'CODE'
CTaskSimpleCreateCarAndGetIn__ctor:
push esi
mov esi, ecx
call near ptr _ZN11CTaskSimpleC2Ev
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi], offset _ZTV28CTaskSimpleCreateCarAndGetIn
mov edx, dword ptr [ecx]
lea eax, [esi + 8]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], ecx
xor eax, eax
mov dword ptr [esi + 018h], eax
mov dword ptr [esi + 014h], edx
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], eax
mov byte ptr [esi + 030h], al
mov byte ptr [esi + 031h], al
mov eax, esi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
