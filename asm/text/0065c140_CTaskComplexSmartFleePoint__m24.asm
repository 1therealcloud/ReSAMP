.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral24GetNodeHeadingFromVectorEff:near
extern sub_65be80:near
public CTaskComplexSmartFleePoint__m24
public loc_65c154
public loc_65c157
public loc_65c191
public loc_65c1a1
public loc_65c1d3
.text segment byte public use32 'CODE'
CTaskComplexSmartFleePoint__m24:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
test eax, eax
push edi
mov edi, ecx
je short loc_65c154
add eax, 030h
jmp short loc_65c157
loc_65c154:
lea eax, [esi + 4]
loc_65c157:
mov edx, dword ptr [eax]
lea ecx, [edi + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esi + 046Ch]
test ah, 1
je short loc_65c191
mov eax, dword ptr [esi + 058Ch]
test eax, eax
je short loc_65c191
push esi
push 02CAh
mov ecx, edi
call near ptr sub_65be80
pop edi
pop esi
ret 4
loc_65c191:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_65c1d3
lea ecx, [esi + 4]
lea eax, [esi + 4]
loc_65c1a1:
fld dword ptr [ecx + 4]
sub esp, 8
fsub dword ptr [edi + 01Ch]
fstp dword ptr [esp + 4]
fld dword ptr [eax]
fsub dword ptr [edi + 018h]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral24GetNodeHeadingFromVectorEff
add esp, 8
push esi
push 0390h
mov ecx, edi
mov byte ptr [edi + 040h], al
call near ptr sub_65be80
pop edi
pop esi
ret 4
loc_65c1d3:
add eax, 030h
jmp short loc_65c1a1
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
