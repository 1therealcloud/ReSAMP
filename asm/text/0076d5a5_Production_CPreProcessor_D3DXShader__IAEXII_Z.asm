.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z:near
extern ?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z:near
extern ?DoElif@CPreProcessor@D3DXShader@@IAEJH@Z:near
extern ?DoElse@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoEndif@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoError@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoIf@CPreProcessor@D3DXShader@@IAEJH@Z:near
extern ?DoInclude@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoLine@CPreProcessor@D3DXShader@@IAEJIPBD@Z:near
extern ?DoPragma@CPreProcessor@D3DXShader@@IAEJXZ:near
extern ?DoUndef@CPreProcessor@D3DXShader@@IAEJPBD@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z:near
extern ?NonNull@CPreProcessor@D3DXShader@@IAEPAVCNode@2@PAV32@@Z:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern ?UintDefine@CPreProcessor@D3DXShader@@IAEIPBD@Z:near
extern _Znwj:near
extern aDivisionByZero:byte
extern aInternalErrorO:byte
extern aInternalErrorS:byte
extern aStack:byte
public ?Production@CPreProcessor@D3DXShader@@IAEXII@Z
public loc_76d5c7
public loc_76d5f2
public loc_76d605
public loc_76d60f
public loc_76d623
public loc_76d635
public loc_76d638
public loc_76d63e
public loc_76d650
public loc_76d65c
public loc_76d668
public loc_76d670
public loc_76d681
public loc_76d695
public loc_76d696
public loc_76d6a2
public loc_76d6b4
public loc_76d6c0
public loc_76d6cc
public loc_76d6d7
public loc_76d6e0
public loc_76d6ed
public loc_76d6f9
public loc_76d712
public loc_76d72d
public loc_76d73d
public loc_76d74b
public loc_76d75d
public loc_76d774
public loc_76d77c
public loc_76d7a2
public loc_76d7b6
public loc_76d7ca
public loc_76d7d6
public loc_76d7df
public loc_76d7ed
public loc_76d7fb
public loc_76d807
public loc_76d809
public loc_76d812
public loc_76d824
public loc_76d83d
public loc_76d848
public loc_76d850
public loc_76d857
public loc_76d862
public loc_76d86a
public loc_76d87b
public loc_76d883
public loc_76d88b
public loc_76d8a6
public loc_76d8a8
public loc_76d8b0
public loc_76d8ba
public loc_76d8c8
public loc_76d8d4
public loc_76d8e7
public loc_76d905
public loc_76d907
public loc_76d910
public loc_76d92a
public loc_76d92d
public loc_76d934
.text segment byte public use32 'CODE'
?Production@CPreProcessor@D3DXShader@@IAEXII@Z:
push ebp
mov ebp, esp
sub esp, 044h
push ebx
push esi
push edi
mov edi, ecx
xor ebx, ebx
xor esi, esi
cmp dword ptr [edi + 02Ch], ebx
db 0Fh,085h,070h,03h,00h,00h ; jne 0x76d92d
mov eax, dword ptr [ebp + 0Ch]
cmp eax, ebx
mov dword ptr [ebp - 4], eax
jbe short loc_76d5f2
loc_76d5c7:
mov ecx, dword ptr [edi + 040h]
dec dword ptr [ebp - 4]
cmp ecx, ebx
db 074h,034h ; je 0x76d605
mov eax, dword ptr [ecx + 8]
mov edx, dword ptr [ebp - 4]
mov dword ptr [ebp + edx*4 - 044h], eax
mov eax, dword ptr [ecx + 0Ch]
mov dword ptr [edi + 040h], eax
mov dword ptr [ecx + 8], ebx
mov dword ptr [ecx + 0Ch], ebx
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
cmp dword ptr [ebp - 4], ebx
ja short loc_76d5c7
loc_76d5f2:
mov eax, dword ptr [ebp + 8]
cmp eax, 02Eh
db 0Fh,087h,0B2h,02h,00h,00h ; ja 0x76d8b0
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x76d934]
dd offset loc_76d934
loc_76d605:
push offset aInternalErrorS
jmp near ptr loc_76d910
loc_76d60f:
mov eax, dword ptr [ebp - 044h]
push 1
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?DoDefine@CPreProcessor@D3DXShader@@IAEJPBDH@Z
jmp near ptr loc_76d8b0
loc_76d623:
mov eax, dword ptr [ebp - 044h]
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?DoUndef@CPreProcessor@D3DXShader@@IAEJPBD@Z
jmp near ptr loc_76d8b0
loc_76d635:
push ebx
jmp short loc_76d63e
loc_76d638:
mov eax, dword ptr [ebp - 040h]
push dword ptr [eax + 018h]
loc_76d63e:
mov eax, dword ptr [ebp - 044h]
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?DoLine@CPreProcessor@D3DXShader@@IAEJIPBD@Z
jmp near ptr loc_76d8b0
loc_76d650:
mov ecx, edi
call near ptr ?DoInclude@CPreProcessor@D3DXShader@@IAEJXZ
jmp near ptr loc_76d8b0
loc_76d65c:
mov ecx, edi
call near ptr ?DoError@CPreProcessor@D3DXShader@@IAEJXZ
jmp near ptr loc_76d8b0
loc_76d668:
mov eax, dword ptr [ebp - 044h]
push dword ptr [eax + 018h]
jmp short loc_76d696
loc_76d670:
mov eax, dword ptr [ebp - 044h]
push ebx
push ebx
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
jmp short loc_76d695
loc_76d681:
mov eax, dword ptr [ebp - 044h]
push ebx
push ebx
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
neg eax
sbb eax, eax
inc eax
loc_76d695:
push eax
loc_76d696:
mov ecx, edi
call near ptr ?DoIf@CPreProcessor@D3DXShader@@IAEJH@Z
jmp near ptr loc_76d8b0
loc_76d6a2:
mov eax, dword ptr [ebp - 044h]
push dword ptr [eax + 018h]
mov ecx, edi
call near ptr ?DoElif@CPreProcessor@D3DXShader@@IAEJH@Z
jmp near ptr loc_76d8b0
loc_76d6b4:
mov ecx, edi
call near ptr ?DoElse@CPreProcessor@D3DXShader@@IAEJXZ
jmp near ptr loc_76d8b0
loc_76d6c0:
mov ecx, edi
call near ptr ?DoEndif@CPreProcessor@D3DXShader@@IAEJXZ
jmp near ptr loc_76d8b0
loc_76d6cc:
push 1
mov ecx, edi
call near ptr ?DoIf@CPreProcessor@D3DXShader@@IAEJH@Z
jmp short loc_76d6e0
loc_76d6d7:
push 1
mov ecx, edi
call near ptr ?DoElif@CPreProcessor@D3DXShader@@IAEJH@Z
loc_76d6e0:
mov ecx, dword ptr [edi + 054h]
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
jmp near ptr loc_76d8b0
loc_76d6ed:
mov ecx, edi
call near ptr ?DoPragma@CPreProcessor@D3DXShader@@IAEJXZ
jmp near ptr loc_76d8b0
loc_76d6f9:
mov esi, dword ptr [ebp - 044h]
push dword ptr [esi + 018h]
mov ecx, edi
mov dword ptr [ebp - 044h], ebx
mov dword ptr [esi + 010h], 2
call near ptr ?UintDefine@CPreProcessor@D3DXShader@@IAEIPBD@Z
jmp short loc_76d774
loc_76d712:
mov esi, dword ptr [ebp - 044h]
push ebx
push ebx
push dword ptr [esi + 018h]
mov ecx, edi
mov dword ptr [ebp - 044h], ebx
mov dword ptr [esi + 010h], 2
call near ptr ?FindDefine@CPreProcessor@D3DXShader@@IAEHPBDPAPAVCNode@2@1@Z
jmp short loc_76d774
loc_76d72d:
mov esi, dword ptr [ebp - 044h]
xor eax, eax
cmp dword ptr [esi + 018h], ebx
mov dword ptr [ebp - 044h], ebx
sete al
jmp short loc_76d774
loc_76d73d:
mov esi, dword ptr [ebp - 044h]
neg dword ptr [esi + 018h]
mov dword ptr [ebp - 044h], ebx
jmp near ptr loc_76d8b0
loc_76d74b:
mov eax, dword ptr [ebp - 040h]
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [eax + 018h]
imul eax, dword ptr [esi + 018h]
mov dword ptr [ebp - 044h], ebx
jmp short loc_76d774
loc_76d75d:
mov eax, dword ptr [ebp - 040h]
mov ecx, dword ptr [eax + 018h]
cmp ecx, ebx
mov esi, dword ptr [ebp - 044h]
mov dword ptr [ebp - 044h], ebx
je short loc_76d77c
mov eax, dword ptr [esi + 018h]
xor edx, edx
div ecx
loc_76d774:
mov dword ptr [esi + 018h], eax
jmp near ptr loc_76d8b0
loc_76d77c:
push offset aDivisionByZero
push 05DFh
lea eax, [edi + 060h]
push eax
lea eax, [edi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [edi + 02Ch], 1
jmp near ptr loc_76d8b0
loc_76d7a2:
mov eax, dword ptr [ebp - 040h]
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [eax + 018h]
add dword ptr [esi + 018h], eax
mov dword ptr [ebp - 044h], ebx
jmp near ptr loc_76d8b0
loc_76d7b6:
mov eax, dword ptr [ebp - 040h]
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [eax + 018h]
sub dword ptr [esi + 018h], eax
mov dword ptr [ebp - 044h], ebx
jmp near ptr loc_76d8b0
loc_76d7ca:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 040h]
cmp eax, dword ptr [ecx + 018h]
loc_76d7d6:
sbb eax, eax
mov dword ptr [ebp - 044h], ebx
neg eax
jmp short loc_76d774
loc_76d7df:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 040h]
cmp dword ptr [ecx + 018h], eax
jmp short loc_76d7d6
loc_76d7ed:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 040h]
cmp dword ptr [ecx + 018h], eax
jmp short loc_76d807
loc_76d7fb:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 040h]
cmp eax, dword ptr [ecx + 018h]
loc_76d807:
sbb eax, eax
loc_76d809:
mov dword ptr [ebp - 044h], ebx
inc eax
jmp near ptr loc_76d774
loc_76d812:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 040h]
sub eax, dword ptr [ecx + 018h]
neg eax
sbb eax, eax
jmp short loc_76d809
loc_76d824:
mov esi, dword ptr [ebp - 044h]
mov eax, dword ptr [esi + 018h]
mov edx, dword ptr [ebp - 040h]
xor ecx, ecx
cmp eax, dword ptr [edx + 018h]
mov dword ptr [ebp - 044h], ebx
setne cl
mov dword ptr [esi + 018h], ecx
jmp short loc_76d8b0
loc_76d83d:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 018h], ebx
mov dword ptr [ebp - 044h], ebx
je short loc_76d850
loc_76d848:
mov eax, dword ptr [ebp - 040h]
cmp dword ptr [eax + 018h], ebx
jne short loc_76d862
loc_76d850:
xor eax, eax
jmp near ptr loc_76d774
loc_76d857:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 018h], ebx
mov dword ptr [ebp - 044h], ebx
je short loc_76d848
loc_76d862:
xor eax, eax
inc eax
jmp near ptr loc_76d774
loc_76d86a:
mov esi, dword ptr [ebp - 044h]
cmp dword ptr [esi + 018h], ebx
mov eax, dword ptr [ebp - 040h]
mov dword ptr [ebp - 044h], ebx
jne short loc_76d87b
mov eax, dword ptr [ebp - 03Ch]
loc_76d87b:
mov eax, dword ptr [eax + 018h]
jmp near ptr loc_76d774
loc_76d883:
mov esi, dword ptr [ebp - 044h]
mov dword ptr [ebp - 044h], ebx
jmp short loc_76d8b0
loc_76d88b:
push 030h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d8a6
lea ecx, [edi + 060h]
push ecx
mov ecx, eax
call near ptr ??0CNodeToken@D3DXShader@@QAE@PBUD3DXTOKEN@1@@Z
mov esi, eax
jmp short loc_76d8a8
loc_76d8a6:
xor esi, esi
loc_76d8a8:
push esi
mov ecx, edi
call near ptr ?NonNull@CPreProcessor@D3DXShader@@IAEPAVCNode@2@PAV32@@Z
loc_76d8b0:
xor eax, eax
cmp dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp + 8], eax
jbe short loc_76d8d4
loc_76d8ba:
mov ecx, dword ptr [ebp + eax*4 - 044h]
cmp ecx, ebx
je short loc_76d8c8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_76d8c8:
mov eax, dword ptr [ebp + 8]
inc eax
cmp eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], eax
jb short loc_76d8ba
loc_76d8d4:
cmp dword ptr [edi + 02Ch], ebx
je short loc_76d8e7
cmp esi, ebx
je short loc_76d92d
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
jmp short loc_76d92d
loc_76d8e7:
push 014h
call near ptr _Znwj
cmp eax, ebx
pop ecx
je short loc_76d905
push offset aStack
push dword ptr [edi + 040h]
mov ecx, eax
push esi
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_76d907
loc_76d905:
xor eax, eax
loc_76d907:
cmp eax, ebx
jne short loc_76d92a
push offset aInternalErrorO
loc_76d910:
push ebx
lea eax, [edi + 060h]
push eax
lea eax, [edi + 4]
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov dword ptr [edi + 02Ch], 1
jmp short loc_76d92d
loc_76d92a:
mov dword ptr [edi + 040h], eax
loc_76d92d:
pop edi
pop esi
pop ebx
leave
ret 8
loc_76d934:
dd offset loc_76d60f
dd offset loc_76d623
dd offset loc_76d635
dd offset loc_76d638
dd offset loc_76d650
dd offset loc_76d65c
dd offset loc_76d668
dd offset loc_76d670
dd offset loc_76d681
dd offset loc_76d6a2
dd offset loc_76d6b4
dd offset loc_76d6c0
dd offset loc_76d6cc
dd offset loc_76d6d7
dd offset loc_76d6ed
dd offset loc_76d883
dd offset loc_76d883
dd offset loc_76d6f9
dd offset loc_76d712
dd offset loc_76d883
dd offset loc_76d72d
dd offset loc_76d73d
dd offset loc_76d883
dd offset loc_76d883
dd offset loc_76d74b
dd offset loc_76d75d
dd offset loc_76d883
dd offset loc_76d7a2
dd offset loc_76d7b6
dd offset loc_76d883
dd offset loc_76d7ca
dd offset loc_76d7df
dd offset loc_76d7ed
dd offset loc_76d7fb
dd offset loc_76d883
dd offset loc_76d812
dd offset loc_76d824
dd offset loc_76d883
dd offset loc_76d83d
dd offset loc_76d883
dd offset loc_76d857
dd offset loc_76d883
dd offset loc_76d86a
dd offset loc_76d883
dd offset loc_76d88b
dd offset loc_76d88b
dd offset loc_76d88b
.text ends
end
