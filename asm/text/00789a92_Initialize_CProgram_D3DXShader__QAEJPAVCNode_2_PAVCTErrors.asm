.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z:near
extern ?SetName@CProgram@D3DXShader@@QAEJPBD@Z:near
extern aA:byte
extern aC_3:byte
extern aR:byte
extern aS_3:byte
extern aV_0:byte
extern unk_879a38:byte
extern unk_879a40:byte
extern unk_87b124:byte
public ?Initialize@CProgram@D3DXShader@@QAEJPAVCNode@2@PAVCTErrors@2@KK@Z
public loc_789aa9
public loc_789b7f
public loc_789ba3
public loc_789ba5
.text segment byte public use32 'CODE'
?Initialize@CProgram@D3DXShader@@QAEJPAVCNode@2@PAVCTErrors@2@KK@Z:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 0Ch]
xor eax, eax
cmp ecx, eax
jne short loc_789aa9
mov eax, 080004005h
jmp near ptr loc_789ba5
loc_789aa9:
mov edx, dword ptr [esp + 8]
push ebx
push edi
push 4
pop ebx
mov dword ptr [esi + 02Ch], ecx
mov ecx, dword ptr [esp + 018h]
push ebx
mov dword ptr [esi + 030h], ecx
mov ecx, dword ptr [esp + 020h]
or edi, 0FFFFFFFFh
push edi
push eax
mov dword ptr [esi + 034h], ecx
push offset unk_87b124
mov ecx, esi
mov dword ptr [esi + 028h], edx
mov dword ptr [esi + 038h], eax
mov dword ptr [esi + 03Ch], eax
mov dword ptr [esi + 040h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 0189h
push offset unk_879a40
mov ecx, esi
mov dword ptr [esi + 04Ch], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 0129h
push offset aC_3
mov ecx, esi
mov dword ptr [esi + 050h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 029h
push offset aV_0
mov ecx, esi
mov dword ptr [esi + 054h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 032h
push offset unk_879a38
mov ecx, esi
mov dword ptr [esi + 058h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 3
push offset aR
mov ecx, esi
mov dword ptr [esi + 05Ch], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 6
push offset aA
mov ecx, esi
mov dword ptr [esi + 060h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
push ebx
push edi
push 0169h
push offset aS_3
mov ecx, esi
mov dword ptr [esi + 064h], eax
call near ptr ?AddPool@CBaseProgram@D3DXShader@@QAEIPBDKII@Z
cmp dword ptr [esi + 4], 8
mov dword ptr [esi + 068h], eax
je short loc_789b7f
mov eax, 08007000Eh
jmp short loc_789ba3
loc_789b7f:
push 0Ah
xor eax, eax
pop ecx
lea edi, [esi + 06Ch]
rep stosd
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 010h]
test eax, eax
jl short loc_789ba3
push 0
mov ecx, esi
call near ptr ?SetName@CProgram@D3DXShader@@QAEJPBD@Z
test eax, eax
jl short loc_789ba3
xor eax, eax
loc_789ba3:
pop edi
pop ebx
loc_789ba5:
pop esi
ret 010h
.text ends
end
