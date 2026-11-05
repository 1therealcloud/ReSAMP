.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed15GetBonePositionER5RwV3djb:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern unk_858b8c:byte
public sub_658af0
public loc_658b57
public loc_658b81
.text segment byte public use32 'CODE'
sub_658af0:
sub esp, 024h
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ecx]
push 0
push 5
lea eax, [esp + 024h]
push eax
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax]
push 0
push 1
lea edx, [esp + 018h]
push edx
call near ptr _ZN4CPed15GetBonePositionER5RwV3djb
fld dword ptr [esp + 010h]
fadd dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 02Ch]
fld dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
fadd dword ptr [esp + 020h]
fxch st(1)
pop esi
fmul dword ptr ds:[unk_858b8c]
lea edx, [eax + 030h]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
jne short loc_658b81
lea edx, [ecx + 4]
lea eax, [ecx + 4]
loc_658b57:
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [eax]
mov eax, dword ptr [esp + 4]
push ecx
mov ecx, dword ptr [esp + 4]
push edx
push eax
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 038h]
mov edx, dword ptr [esp + 038h]
push edx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 038h
ret 4
loc_658b81:
add eax, 030h
jmp short loc_658b57
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
