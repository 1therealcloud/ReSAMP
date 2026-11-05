.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral24GetNodeHeadingFromVectorEff:near
public sub_65be40
public loc_65be55
public loc_65be76
.text segment byte public use32 'CODE'
sub_65be40:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
test eax, eax
push esi
lea esi, [eax + 030h]
jne short loc_65be76
lea esi, [edx + 4]
lea eax, [edx + 4]
loc_65be55:
fld dword ptr [esi + 4]
sub esp, 8
fsub dword ptr [ecx + 01Ch]
fstp dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [ecx + 018h]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral24GetNodeHeadingFromVectorEff
add esp, 8
pop esi
ret 4
loc_65be76:
add eax, 030h
jmp short loc_65be55
db 090h,090h,090h,090h,090h
.text ends
end
