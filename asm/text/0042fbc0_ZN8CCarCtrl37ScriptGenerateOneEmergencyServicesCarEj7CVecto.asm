.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?CCarCtrl__JoinCarWithRoadSystemGotoCoors:near
extern _ZN8CCarCtrl31GenerateOneEmergencyServicesCarEj7CVector:near
extern unk_8e4cd0:byte
public _ZN8CCarCtrl37ScriptGenerateOneEmergencyServicesCarEj7CVector
public loc_42fc35
.text segment byte public use32 'CODE'
_ZN8CCarCtrl37ScriptGenerateOneEmergencyServicesCarEj7CVector:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
lea ecx, [eax + eax*4]
cmp byte ptr [ecx*4 + unk_8e4cd0], 1
push esi
push edi
jne short loc_42fc35
mov edi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 020h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], edi
mov dword ptr [edx + 4], ebx
push eax
mov dword ptr [edx + 8], ebp
call near ptr _ZN8CCarCtrl31GenerateOneEmergencyServicesCarEj7CVector
mov esi, eax
add esp, 010h
test esi, esi
je short loc_42fc35
db 068h,00h,00h,00h,00h ; push 0
lea eax, [esi + 03ECh]
mov dword ptr [eax], edi
push 0
lea ecx, [esp + 020h]
push ecx
mov dword ptr [eax + 4], ebx
push esi
mov dword ptr [eax + 8], ebp
call near ptr ?CCarCtrl__JoinCarWithRoadSystemGotoCoors
add esp, 010h
test al, al
setne dl
add dl, 8
mov byte ptr [esi + 03BAh], dl
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
ret
loc_42fc35:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
