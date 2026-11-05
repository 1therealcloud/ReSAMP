.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
public loc_76facc
public loc_76fad1
public loc_76fadc
.text segment byte public use32 'CODE'
?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z:
push esi
xor edx, edx
push edi
xor esi, esi
loc_76facc:
mov eax, dword ptr [ecx + esi*4]
jmp short loc_76fadc
loc_76fad1:
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [edi + edx*4], eax
mov eax, dword ptr [eax + 020h]
inc edx
loc_76fadc:
test eax, eax
jne short loc_76fad1
inc esi
cmp esi, 7
jb short loc_76facc
pop edi
pop esi
ret 4
.text ends
end
