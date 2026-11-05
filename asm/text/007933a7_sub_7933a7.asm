.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CAssembler@D3DXShader@@QAE@XZ:near
extern ??1CAssembler@D3DXShader@@QAE@XZ:near
extern ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern sub_7835de:near
extern unknown_libname_29:near
public sub_7933a7
public loc_7933e1
public loc_7933e3
public loc_7933e7
public loc_793403
public loc_793430
.text segment byte public use32 'CODE'
sub_7933a7:
push ebp
mov ebp, esp
sub esp, 080h
push ebx
push esi
mov esi, ecx
push edi
lea ecx, [ebp - 080h]
xor edi, edi
call near ptr ??0CAssembler@D3DXShader@@QAE@XZ
xor ebx, ebx
cmp dword ptr [ebp + 8], ebx
je short loc_7933e7
push 8
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7933e1
push dword ptr [esi + 0Ch]
mov ecx, eax
push esi
call near ptr unknown_libname_29
mov ebx, eax
jmp short loc_7933e3
loc_7933e1:
xor ebx, ebx
loc_7933e3:
test ebx, ebx
je short loc_793430
loc_7933e7:
push 038h
call near ptr _Znwj
xor edi, edi
cmp eax, edi
pop ecx
je short loc_793403
push edi
lea ecx, [esi + 020h]
push ecx
mov ecx, eax
call near ptr sub_7835de
mov edi, eax
loc_793403:
test edi, edi
je short loc_793430
lea eax, [edi + 030h]
push eax
mov eax, dword ptr [esi]
push ebx
and eax, 5
push eax
push dword ptr [esi + 4]
lea ecx, [ebp - 080h]
call near ptr ?Assemble@CAssembler@D3DXShader@@QAEJPAVCPreProcessor@2@KPAVCFragmentConstants@2@PAPAUID3DXBuffer@@@Z
test eax, eax
jge short loc_793430
xor eax, eax
inc eax
mov dword ptr [esi + 040h], eax
mov edx, dword ptr [edi]
push eax
mov ecx, edi
call dword ptr [edx]
xor edi, edi
loc_793430:
push ebx
call near ptr _ZdlPv
pop ecx
lea ecx, [ebp - 080h]
call near ptr ??1CAssembler@D3DXShader@@QAE@XZ
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 4
.text ends
end
