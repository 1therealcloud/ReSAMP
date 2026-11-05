.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed:near
extern _ZN20CTaskComplexEnterCar14ControlSubTaskEP4CPed:near
public CTask_86EB6C__m28
public loc_640575
.text segment byte public use32 'CODE'
CTask_86EB6C__m28:
push esi
mov esi, ecx
mov al, byte ptr [esi + 028h]
test al, al
push edi
mov edi, dword ptr [esp + 0Ch]
jne short loc_640575
mov eax, dword ptr [esi + 050h]
test eax, eax
je short loc_640575
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
jne short loc_640575
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push 0
push 1
push edi
call dword ptr [eax + 018h]
test al, al
je short loc_640575
push 0
push 0C8h
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar13CreateSubTaskEiP4CPed
pop edi
pop esi
ret 4
loc_640575:
push edi
mov ecx, esi
call near ptr _ZN20CTaskComplexEnterCar14ControlSubTaskEP4CPed
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
