.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi:near
public _ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed
public loc_674103
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander18CreateFirstSubTaskEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov eax, dword ptr [edi + 046Ch]
test ah, 1
mov esi, ecx
je short loc_674103
push 02C0h
push edi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
pop edi
pop esi
ret 4
loc_674103:
mov eax, dword ptr [esi]
push edi
call dword ptr [eax + 034h]
mov edx, dword ptr [esi]
lea eax, [esi + 010h]
push eax
movzx eax, byte ptr [eax]
lea ecx, [esi + 01Ch]
push ecx
lea ecx, [esi + 018h]
push ecx
push eax
push edi
mov ecx, esi
call dword ptr [edx + 038h]
push 0384h
mov ecx, esi
push edi
call near ptr _ZN18CTaskComplexWander13CreateSubTaskEPK4CPedi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
