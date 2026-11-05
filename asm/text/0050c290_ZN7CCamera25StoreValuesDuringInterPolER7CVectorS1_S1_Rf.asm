.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral11GetATanOfXYEff:near
public _ZN7CCamera25StoreValuesDuringInterPolER7CVectorS1_S1_Rf
.text segment byte public use32 'CODE'
_ZN7CCamera25StoreValuesDuringInterPolER7CVectorS1_S1_Rf:
sub esp, 0Ch
push ebx
push esi
push edi
mov esi, ecx
mov ecx, dword ptr [esp + 01Ch]
mov edx, ecx
mov edi, dword ptr [edx]
lea eax, [esi + 0914h]
mov dword ptr [eax], edi
mov edi, dword ptr [edx + 4]
mov dword ptr [eax + 4], edi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov edx, dword ptr [esp + 020h]
mov ebx, dword ptr [edx]
lea eax, [esi + 0920h]
mov edi, eax
mov dword ptr [edi], ebx
mov ebx, dword ptr [edx + 4]
mov dword ptr [edi + 4], ebx
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 8], edx
mov edi, dword ptr [esp + 024h]
mov ebx, dword ptr [edi]
lea edx, [esi + 092Ch]
mov dword ptr [edx], ebx
mov ebx, dword ptr [edi + 4]
mov dword ptr [edx + 4], ebx
mov edi, dword ptr [edi + 8]
mov dword ptr [edx + 8], edi
mov edx, dword ptr [esp + 028h]
mov edx, dword ptr [edx]
mov dword ptr [esi + 0ECh], edx
fld dword ptr [ecx]
fsub dword ptr [eax]
fstp dword ptr [esp + 0Ch]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [ecx + 8]
mov ecx, dword ptr [esp + 0Ch]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 010h]
push eax
push ecx
fstp dword ptr [esp + 01Ch]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esi + 0104h]
fld dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
fmul dword ptr [esp + 018h]
add esp, 8
fld dword ptr [esp + 0Ch]
push edx
fmul dword ptr [esp + 010h]
push ecx
faddp st(1), st(0)
fsqrt
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fstp dword ptr [esi + 0100h]
add esp, 8
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 010h
db 090h,090h
.text ends
end
