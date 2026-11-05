.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDanger__ctor:near
extern CEventDanger__dtor:near
extern _CSurfaceData__isSand:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN10FxSystem_c10EnablePrimEih:near
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c12SetOffsetPosEP5RwV3d:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN6CTimer14m_FrameCounterE:byte
extern _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly:near
extern _eh_handler_6b0690:near
extern aHeli_dust:byte
extern g_fxMan:byte
extern g_surfaceInfos:byte
extern unk_858b3c:byte
extern unk_858ca4:byte
extern unk_858cec:byte
extern unk_8598b0:byte
extern unk_87125c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN11CAutomobile16DoHeliDustEffectEff
public loc_6b06cb
public loc_6b06d4
public loc_6b06ea
public loc_6b06ed
public loc_6b0743
public loc_6b074c
public loc_6b0751
public loc_6b0754
public loc_6b078e
public loc_6b07a6
public loc_6b07ae
public loc_6b07ca
public loc_6b07d7
public loc_6b0818
public loc_6b0859
public loc_6b0863
public loc_6b08b1
public loc_6b0906
public loc_6b0920
public loc_6b0923
public loc_6b096d
public loc_6b0995
public loc_6b099b
public loc_6b09a1
public loc_6b09bb
public loc_6b09be
public loc_6b0a1c
public loc_6b0a2d
public loc_6b0a36
public loc_6b0a53
public loc_6b0a55
public loc_6b0a70
.text segment byte public use32 'CODE'
_ZN11CAutomobile16DoHeliDustEffectEff:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6b0690
push eax
mov dword ptr fs:[0], esp
sub esp, 078h
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 0594h]
cmp ecx, 3
push edi
jne short loc_6b06cb
fld dword ptr [esi + 084Ch]
fcomp dword ptr ds:[unk_87125c]
fnstsw ax
test ah, 041h
je short loc_6b06d4
loc_6b06cb:
cmp ecx, 4
jne near ptr loc_6b0a53
loc_6b06d4:
mov eax, dword ptr [esi + 014h]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 018h], 0C47A0000h
je short loc_6b06ea
add eax, 030h
jmp short loc_6b06ed
loc_6b06ea:
lea eax, [esi + 4]
loc_6b06ed:
push ebx
push ebx
push ebx
push ebx
push ebx
push ebx
push 1
lea ecx, [esp + 03Ch]
push ecx
lea edx, [esp + 078h]
push edx
push 0C47A0000h
push eax
call near ptr _ZN6CWorld19ProcessVerticalLineERK7CVectorfR9CColPointRP7CEntitybbbbbbP15CStoredCollPoly
movzx ecx, byte ptr [esp + 0A7h]
mov eax, dword ptr [esp + 08Ch]
add esp, 02Ch
push ecx
mov ecx, offset g_surfaceInfos
mov dword ptr [esp + 018h], eax
call near ptr _CSurfaceData__isSand
mov byte ptr [esp + 0Fh], al
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
mov byte ptr [esp + 0Eh], bl
lea edx, [eax + 030h]
jne short loc_6b074c
lea edx, [esi + 4]
lea ecx, [esi + 4]
loc_6b0743:
cmp eax, ebx
je short loc_6b0751
add eax, 030h
jmp short loc_6b0754
loc_6b074c:
lea ecx, [eax + 030h]
jmp short loc_6b0743
loc_6b0751:
lea eax, [esi + 4]
loc_6b0754:
mov edx, dword ptr [edx + 8]
mov ecx, dword ptr [ecx + 4]
push ebx
push ebx
lea edi, [esp + 020h]
push edi
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_6b078e
fld dword ptr [esp + 018h]
fcomp dword ptr [esp + 014h]
fnstsw ax
test ah, 041h
jne short loc_6b078e
mov eax, dword ptr [esp + 018h]
mov dword ptr [esp + 014h], eax
mov byte ptr [esp + 0Eh], 1
loc_6b078e:
mov di, word ptr [esi + 022h]
fld dword ptr ds:[unk_858ca4]
cmp di, 01F5h
je short loc_6b07a6
cmp di, 01D1h
jne short loc_6b07ae
loc_6b07a6:
fstp st(0)
fld dword ptr ds:[unk_858b3c]
loc_6b07ae:
fmul dword ptr [esp + 098h]
mov eax, dword ptr ds:[unk_b6f03c]
cmp eax, ebx
lea edx, [eax + 030h]
fstp dword ptr [esp + 01Ch]
jne short loc_6b07ca
mov edx, offset unk_b6f02c
loc_6b07ca:
mov ecx, dword ptr [esi + 014h]
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_6b07d7
lea eax, [esi + 4]
loc_6b07d7:
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fld dword ptr [eax]
fsub dword ptr [edx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
fcomp dword ptr ds:[unk_8598b0]
fnstsw ax
test ah, 5
jp near ptr loc_6b0a55
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_6b0818
lea eax, [esi + 4]
loc_6b0818:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 014h]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_6b0a55
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
push ebp
xor edx, edx
mov ebp, 014h
div ebp
pop ebp
test edx, edx
jne short loc_6b08b1
cmp di, 0208h
mov dword ptr [esp + 010h], 041A00000h
jne short loc_6b0859
mov dword ptr [esp + 010h], 041F00000h
loc_6b0859:
cmp ecx, ebx
lea eax, [ecx + 030h]
jne short loc_6b0863
lea eax, [esi + 4]
loc_6b0863:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 014h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jp short loc_6b08b1
mov ecx, dword ptr [esp + 010h]
push ecx
push esi
lea ecx, [esp + 044h]
call near ptr CEventDanger__ctor
lea edx, [esp + 03Ch]
push ebx
push edx
mov dword ptr [esp + 094h], ebx
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 03Ch]
mov dword ptr [esp + 08Ch], 0FFFFFFFFh
call near ptr CEventDanger__dtor
loc_6b08b1:
cmp dword ptr [esi + 0580h], ebx
jne short loc_6b0906
push 1
push ebx
lea eax, [esp + 038h]
push eax
push offset aHeli_dust
mov ecx, offset g_fxMan
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
cmp eax, ebx
mov dword ptr [esi + 0580h], eax
je short loc_6b0906
push 1
mov ecx, eax
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [esi + 0580h]
call near ptr _ZN10FxSystem_c4PlayEv
loc_6b0906:
mov ecx, dword ptr [esi + 0580h]
cmp ecx, ebx
je near ptr loc_6b0a70
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6b0920
add eax, 030h
jmp short loc_6b0923
loc_6b0920:
lea eax, [esi + 4]
loc_6b0923:
fld dword ptr [eax + 8]
fsub dword ptr [esp + 014h]
fsubr dword ptr [esp + 01Ch]
fdiv dword ptr [esp + 01Ch]
fmul dword ptr [esp + 094h]
fld st(0)
fmul st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 0984h]
fnstsw ax
test ah, 041h
jne short loc_6b096d
fld dword ptr [esi + 0984h]
fadd dword ptr ds:[unk_858cec]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 5
jnp short loc_6b099b
jmp short loc_6b0995
loc_6b096d:
fld dword ptr [esp + 010h]
fcomp dword ptr [esi + 0984h]
fnstsw ax
test ah, 5
jp short loc_6b09a1
fld dword ptr [esi + 0984h]
fsub dword ptr ds:[unk_858cec]
fcom dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
je short loc_6b099b
loc_6b0995:
fstp st(0)
fld dword ptr [esp + 010h]
loc_6b099b:
fstp dword ptr [esi + 0984h]
loc_6b09a1:
mov edx, dword ptr [esi + 0984h]
push edx
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
mov eax, dword ptr [esi + 014h]
cmp eax, ebx
je short loc_6b09bb
add eax, 030h
jmp short loc_6b09be
loc_6b09bb:
lea eax, [esi + 4]
loc_6b09be:
mov ecx, dword ptr [eax]
mov dword ptr [esp + 024h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 028h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 02Ch], eax
lea edx, [esp + 024h]
mov dword ptr [esp + 02Ch], ecx
mov ecx, dword ptr [esi + 0580h]
push edx
call near ptr _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
cmp byte ptr [esp + 0Eh], bl
mov ecx, dword ptr [esi + 0580h]
je short loc_6b0a1c
push ebx
push ebx
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr [esi + 0580h]
push ebx
push 1
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr [esi + 0580h]
push 1
push 2
call near ptr _ZN10FxSystem_c10EnablePrimEih
jmp short loc_6b0a70
loc_6b0a1c:
cmp byte ptr [esp + 0Fh], bl
je short loc_6b0a2d
push ebx
push ebx
call near ptr _ZN10FxSystem_c10EnablePrimEih
push 1
jmp short loc_6b0a36
loc_6b0a2d:
push 1
push ebx
call near ptr _ZN10FxSystem_c10EnablePrimEih
push ebx
loc_6b0a36:
mov ecx, dword ptr [esi + 0580h]
push 1
call near ptr _ZN10FxSystem_c10EnablePrimEih
mov ecx, dword ptr [esi + 0580h]
push ebx
push 2
call near ptr _ZN10FxSystem_c10EnablePrimEih
jmp short loc_6b0a70
loc_6b0a53:
xor ebx, ebx
loc_6b0a55:
mov ecx, dword ptr [esi + 0580h]
cmp ecx, ebx
je short loc_6b0a70
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 0580h], ebx
mov dword ptr [esi + 0984h], ebx
loc_6b0a70:
mov ecx, dword ptr [esp + 084h]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 084h
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
