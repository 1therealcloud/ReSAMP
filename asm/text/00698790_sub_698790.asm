.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_698790
public loc_6987a7
public loc_6987b4
public loc_6987b8
.text segment byte public use32 'CODE'
_sub_698790:
mov edx, dword ptr [esp + 8]
movzx ecx, word ptr [edx]
push esi
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi]
cmp ecx, eax
je short loc_6987a7
cmp ecx, dword ptr [esi + 4]
jne short loc_6987b8
loc_6987a7:
movzx ecx, word ptr [edx + 2]
cmp ecx, eax
je short loc_6987b4
cmp ecx, dword ptr [esi + 4]
jne short loc_6987b8
loc_6987b4:
movzx ecx, word ptr [edx + 4]
loc_6987b8:
mov edx, dword ptr [esp + 014h]
lea ecx, [ecx + ecx*2]
fld dword ptr [edx + ecx*4 + 8]
lea ecx, [edx + ecx*4]
lea eax, [eax + eax*2]
fsub dword ptr [edx + eax*4 + 8]
lea eax, [edx + eax*4]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
pop esi
fld dword ptr [ecx]
fsub dword ptr [eax]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
