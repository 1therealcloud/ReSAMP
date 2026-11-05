.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern aInternalErrorP:byte
public ?NonNull@CPreProcessor@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
public loc_76c8eb
public loc_76c8ed
.text segment byte public use32 'CODE'
?NonNull@CPreProcessor@D3DXShader@@IAEPAVCNode@2@PAV32@@Z:
mov eax, dword ptr [esp + 4]
test eax, eax
push esi
mov esi, ecx
jne short loc_76c8ed
cmp dword ptr [esi + 02Ch], eax
jne short loc_76c8eb
push offset aInternalErrorP
push eax
lea eax, [esi + 060h]
push eax
lea eax, [esi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [esi + 02Ch], 1
loc_76c8eb:
xor eax, eax
loc_76c8ed:
pop esi
ret 4
.text ends
end
