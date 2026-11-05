.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Scale_0:near
extern CVector__Sub:near
extern Pads:byte
extern TheText:byte
extern _Z16FindPlayerWantedi:near
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN11CPlayerInfo9AddHealthEi:near
extern _ZN21CAEVehicleAudioEntity13AddAudioEventEif:near
extern _ZN23CAEPedSpeechAudioEntity9SetCJMoodEsjsss:near
extern _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_:near
extern _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed:near
extern _ZN4CPad10StartShakeEshj:near
extern _ZN4CPad13GetAccelerateEv:near
extern _ZN4CPad22ConversationNoJustDownEv:near
extern _ZN4CPad23ConversationYesJustDownEv:near
extern _ZN4CPad6GetPadEi:near
extern _ZN4CPad8GetBrakeEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CStats13IncrementStatEtf:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN7CWanted14SetWantedLevelEi:near
extern _ZN9CMessages10AddMessageEPKcPtjtb:near
extern _ZN9CMessages13ClearMessagesEh:near
extern __ftol2:near
extern _max:near
extern _max_0:near
extern _rand:near
extern aPros_01:byte
extern aPros_02:byte
extern aPros_06:byte
extern aPros_09:byte
extern dummy_4893E0:near
extern randomf:near
extern sub_65da70:near
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c4c:byte
extern unk_863e0c:byte
extern unk_86f84c:byte
extern unk_86f850:byte
extern unk_86f854:byte
extern unk_86f85c:byte
extern unk_96918a:byte
extern unk_b6f0d8:byte
public _ZN29CTaskComplexProstituteSolicit14ControlSubTaskEP4CPed
public loc_6669f6
public loc_6669fb
public loc_666a05
public loc_666a09
public loc_666a34
public loc_666ab3
public loc_666af1
public loc_666b34
public loc_666b45
public loc_666b75
public loc_666b85
public loc_666bfc
public loc_666c41
public loc_666c48
public loc_666c90
public loc_666cc7
public loc_666cd1
public loc_666cd4
public loc_666ce0
public loc_666ce3
public loc_666d0c
public loc_666d1d
public loc_666d62
public loc_666d65
public loc_666d71
public loc_666d74
public loc_666daa
public loc_666db4
public loc_666e06
public loc_666e0f
public loc_666e10
public loc_666e1c
public loc_666e53
public loc_666e7c
public loc_666e9e
public loc_666ea0
public loc_666ed4
public loc_666f2c
public loc_666f3a
public loc_666f48
public loc_666f76
public loc_666f8b
public loc_666f8e
public loc_666fae
public loc_666fb1
public loc_66700b
public loc_667017
public loc_66701a
public loc_66701d
public loc_66702f
public loc_66703b
public loc_66703e
public loc_667040
public loc_6670ae
public loc_6670b0
public loc_6670b5
public loc_6670e2
public loc_66711b
public loc_66714b
public loc_6671b3
public loc_6671d3
public loc_667202
public loc_66722c
public loc_66724e
public loc_66726f
public loc_667282
public loc_667297
public loc_66729a
.text segment byte public use32 'CODE'
_ZN29CTaskComplexProstituteSolicit14ControlSubTaskEP4CPed:
sub esp, 030h
push ebx
push esi
mov esi, ecx
mov ax, word ptr [esi + 02Ch]
xor ecx, ecx
mov cl, al
shr cl, 1
push edi
and ecx, 1
test cx, cx
je short loc_6669fb
test ah, 1
jne short loc_6669f6
or eax, 0100h
jmp short loc_666a05
loc_6669f6:
test cx, cx
jne short loc_666a09
loc_6669fb:
test ah, 1
je short loc_666a09
and eax, 0FEFFh
loc_666a05:
mov word ptr [esi + 02Ch], ax
loc_666a09:
mov edx, dword ptr [esi + 0Ch]
mov ebx, dword ptr [esp + 040h]
push edx
push ebx
call near ptr _ZN29CTaskComplexProstituteSolicit11IsTaskValidEP4CPedS1_
add esp, 8
test al, al
mov edi, 4
jne short loc_666a34
xor eax, eax
mov ax, word ptr [esi + 02Ch]
and eax, 0FEFFh
or eax, edi
mov word ptr [esi + 02Ch], ax
loc_666a34:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, eax
test byte ptr [esi + 02Ch], 4
mov dword ptr [esp + 020h], ecx
je near ptr loc_666af1
xor eax, eax
mov ax, word ptr [esi + 02Ah]
test ax, ax
je short loc_666ab3
sub eax, ecx
test ax, ax
mov word ptr [esi + 02Ah], ax
jg near ptr loc_666e10
push -1
push -1
push -1
push 01D4C0h
push 9
call near ptr _ZN23CAEPedSpeechAudioEntity9SetCJMoodEsjsss
mov ecx, dword ptr [esi + 0Ch]
add esp, 014h
push 0
push 0
push 0
push 03F800000h
push 0
push 0Bh
call near ptr _ZN4CPed3SayEtjfhhh
mov eax, dword ptr [esi + 8]
pop edi
mov word ptr [esi + 02Ah], 0
pop esi
pop ebx
add esp, 030h
ret 4
loc_666ab3:
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02C0h
je near ptr loc_666e10
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push 0
push 1
push ebx
call dword ptr [edx + 018h]
test al, al
je near ptr loc_666e10
push ebx
push 02C0h
mov ecx, esi
call near ptr _ZN29CTaskComplexProstituteSolicit13CreateSubTaskEiP4CPed
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_666af1:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 0CBh
jne near ptr loc_666b85
mov ecx, offset Pads
call near ptr _ZN4CPad23ConversationYesJustDownEv
test al, al
je short loc_666b45
mov ecx, dword ptr [esi + 0Ch]
or byte ptr [esi + 02Dh], 4
test ecx, ecx
je short loc_666b34
push 0
push 0
push 0
push 03F800000h
push 0
push 0C4h
call near ptr _ZN4CPed3SayEtjfhhh
loc_666b34:
mov edx, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [edx + 020h]
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_666b45:
mov ecx, offset Pads
call near ptr _ZN4CPad22ConversationNoJustDownEv
test al, al
je near ptr loc_666e10
mov ecx, dword ptr [esi + 0Ch]
test ecx, ecx
je short loc_666b75
push 0
push 0
push 0
push 03F800000h
push 0
push 0C3h
call near ptr _ZN4CPed3SayEtjfhhh
loc_666b75:
or word ptr [esi + 02Ch], di
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_666b85:
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 038Bh
je near ptr loc_667282
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 02BCh
je near ptr loc_667282
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
cmp eax, 02D5h
jne near ptr loc_666e10
cmp dword ptr ds:[unk_b6f0d8], 1
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esp + 010h], edi
jne short loc_666bfc
mov eax, dword ptr [esi + 8]
xor ecx, ecx
mov cx, word ptr [esi + 02Ch]
mov dword ptr [esi + 01Ch], edi
pop edi
mov word ptr [esi + 02Ah], 01F40h
and ecx, 0FEFFh
or ecx, 0880h
mov word ptr [esi + 02Ch], cx
pop esi
pop ebx
add esp, 030h
ret 4
loc_666bfc:
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 058Ch]
push 042480000h
add eax, 044h
push eax
lea ecx, [esp + 038h]
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
lea ecx, [esp + 030h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_86f84c]
fnstsw ax
test ah, 5
jp near ptr loc_666cc7
mov al, byte ptr [esi + 02Ch]
test al, al
mov byte ptr [esp + 0Fh], 1
jns short loc_666c48
loc_666c41:
and byte ptr [esi + 02Ch], 07Fh
mov dword ptr [esi + 01Ch], edi
loc_666c48:
push ebp
push -1
call near ptr _Z16FindPlayerWantedi
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [esi + 020h]
add esp, 4
cmp edi, eax
jbe near ptr loc_666db4
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 044h]
and byte ptr [esi + 02Ch], 0C7h
add edx, 03E8h
mov dword ptr [esi + 020h], edx
mov ecx, dword ptr [eax + 047Ch]
xor ebp, ebp
call near ptr dummy_4893E0
mov dword ptr [esp + 020h], eax
jmp short loc_666c90
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_666c90:
mov ecx, dword ptr [esp + 020h]
mov edi, dword ptr [ecx + ebp*4]
test edi, edi
je near ptr loc_666daa
mov ebx, dword ptr [esi + 0Ch]
cmp edi, ebx
je near ptr loc_666daa
cmp dword ptr [edi + 0598h], 016h
je near ptr loc_666daa
mov ecx, dword ptr [esp + 044h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_666cd1
lea ecx, [eax + 030h]
jmp short loc_666cd4
loc_666cc7:
mov byte ptr [esp + 0Fh], 0
jmp near ptr loc_666c41
loc_666cd1:
add ecx, 4
loc_666cd4:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_666ce0
add eax, 030h
jmp short loc_666ce3
loc_666ce0:
lea eax, [edi + 4]
loc_666ce3:
push ecx
push eax
lea edx, [esp + 03Ch]
push edx
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 034h]
call near ptr CVector__MagnitudeSqr
fcom dword ptr ds:[unk_86f854]
fnstsw ax
test ah, 5
jp short loc_666d0c
or byte ptr [esi + 02Ch], 010h
loc_666d0c:
fcomp dword ptr ds:[unk_86f850]
fnstsw ax
test ah, 5
jp short loc_666d1d
or byte ptr [esi + 02Ch], 8
loc_666d1d:
cmp dword ptr [edi + 0598h], 6
jne near ptr loc_666daa
test byte ptr [esi + 02Ch], 2
je short loc_666daa
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_666daa
cmp dword ptr [eax + 02Ch], 1
jge short loc_666daa
mov eax, dword ptr [ebx + 058Ch]
mov ecx, dword ptr [eax + 01Ch]
mov bl, byte ptr [eax + 01Ch]
and ecx, 0FFFFFFFEh
mov dword ptr [eax + 01Ch], ecx
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
and bl, 1
test ecx, ecx
je short loc_666d62
add ecx, 030h
jmp short loc_666d65
loc_666d62:
lea ecx, [eax + 4]
loc_666d65:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_666d71
add eax, 030h
jmp short loc_666d74
loc_666d71:
lea eax, [edi + 4]
loc_666d74:
push 0
push 1
push 0
push 1
push 0
push 1
push 1
push ecx
push eax
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
mov ecx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [ecx + 058Ch]
mov edx, dword ptr [ecx + 01Ch]
xor ebx, edx
and ebx, 1
xor edx, ebx
add esp, 024h
test al, al
mov dword ptr [ecx + 01Ch], edx
je short loc_666daa
or byte ptr [esi + 02Ch], 020h
loc_666daa:
inc ebp
cmp ebp, 010h
jl near ptr loc_666c90
loc_666db4:
mov ax, word ptr [esi + 02Ch]
test al, 1
je near ptr loc_666e53
mov cl, byte ptr [esp + 013h]
test cl, cl
je short loc_666e0f
mov edx, dword ptr [esp + 014h]
sub edx, dword ptr [esi + 01Ch]
cmp edx, 0FA0h
jbe short loc_666e0f
test al, 8
jne short loc_666e1c
and eax, 0FFFEh
or eax, 2
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esp + 014h]
push offset aPros_02
mov ecx, offset TheText
mov dword ptr [esi + 024h], eax
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 07D0h
loc_666e06:
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
loc_666e0f:
pop ebp
loc_666e10:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_666e1c:
test ah, 010h
jne short loc_666e0f
push offset aPros_01
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 0BB8h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
mov eax, dword ptr [esi + 8]
add esp, 010h
or byte ptr [esi + 02Dh], 010h
pop ebp
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_666e53:
test al, 2
je short loc_666e0f
test al, 040h
je short loc_666e7c
and eax, 0FFBFh
push 03F800000h
push 0BEh
mov word ptr [esi + 02Ch], ax
mov word ptr [esi + 02Ah], 03A98h
call near ptr _ZN6CStats13IncrementStatEtf
add esp, 8
loc_666e7c:
mov ecx, offset Pads
call near ptr _ZN4CPad13GetAccelerateEv
test ax, ax
jne short loc_666e9e
mov ecx, offset Pads
call near ptr _ZN4CPad8GetBrakeEv
test ax, ax
jne short loc_666e9e
xor bl, bl
jmp short loc_666ea0
loc_666e9e:
mov bl, 1
loc_666ea0:
call near ptr _rand
mov cl, byte ptr [esi + 02Ch]
mov ebp, eax
xor al, al
test cl, 020h
je short loc_666ed4
mov ecx, dword ptr [esp + 018h]
test ecx, ecx
je short loc_666ed4
cmp dword ptr [ecx + 02Ch], 1
jge short loc_666ed4
push 1
push -1
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted14SetWantedLevelEi
mov al, 1
loc_666ed4:
test bl, bl
jne near ptr loc_6671d3
test byte ptr [esi + 02Ch], 010h
jne near ptr loc_6671d3
test al, al
jne near ptr loc_6671d3
mov cx, word ptr [esp + 024h]
sub word ptr [esi + 028h], cx
mov ax, word ptr [esi + 028h]
test ax, ax
jg near ptr loc_6670b5
push 0BF666666h
push 0BF000000h
call near ptr randomf
fstp dword ptr [esp + 020h]
mov ax, word ptr [esi + 02Ah]
add esp, 8
cmp ax, 02710h
jle short loc_666f2c
mov word ptr [esi + 028h], 0352h
jmp short loc_666f76
loc_666f2c:
cmp ax, 01388h
jle short loc_666f3a
mov word ptr [esi + 028h], 01C2h
jmp short loc_666f76
loc_666f3a:
cmp ax, 03E8h
jle short loc_666f48
mov word ptr [esi + 028h], 078h
jmp short loc_666f76
loc_666f48:
fld dword ptr [esp + 018h]
push 0
fmul dword ptr ds:[unk_858b8c]
push 078h
push 03E8h
push 0
fstp dword ptr [esp + 028h]
mov word ptr [esi + 028h], 0352h
call near ptr _ZN4CPad6GetPadEi
add esp, 4
mov ecx, eax
call near ptr _ZN4CPad10StartShakeEshj
loc_666f76:
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [ecx + 058Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_666f8b
add eax, 030h
jmp short loc_666f8e
loc_666f8b:
lea eax, [edi + 4]
loc_666f8e:
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [ecx + 014h]
test eax, eax
mov dword ptr [esp + 02Ch], edx
je short loc_666fae
add eax, 030h
jmp short loc_666fb1
loc_666fae:
lea eax, [ecx + 4]
loc_666fb1:
fld dword ptr [ecx + 08Ch]
mov edx, dword ptr [eax]
sub esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [edi + 08Ch]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
fmul dword ptr ds:[unk_863e0c]
mov dword ptr [esp + 040h], edx
mov dword ptr [esp + 044h], eax
fstp dword ptr [esp]
push 043160000h
call near ptr _max
fstp dword ptr [esp + 4]
add esp, 4
call near ptr _max_0
mov ebx, dword ptr [esp + 04Ch]
mov eax, ebp
add esp, 8
and eax, 1
je short loc_66700b
fld dword ptr [esp + 038h]
jmp short loc_66701d
loc_66700b:
mov ecx, dword ptr [ebx + 014h]
test ecx, ecx
je short loc_667017
add ecx, 030h
jmp short loc_66701a
loc_667017:
lea ecx, [ebx + 4]
loc_66701a:
fld dword ptr [ecx + 4]
loc_66701d:
test eax, eax
fsub dword ptr [esp + 02Ch]
fstp dword ptr [esp + 01Ch]
je short loc_66702f
fld dword ptr [esp + 034h]
jmp short loc_667040
loc_66702f:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_66703b
add eax, 030h
jmp short loc_66703e
loc_66703b:
lea eax, [ebx + 4]
loc_66703e:
fld dword ptr [eax]
loc_667040:
fsub dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 01Ch]
push 0
push ecx
fstp dword ptr [esp + 028h]
mov edx, dword ptr [esp + 028h]
fmul dword ptr [esp + 020h]
push edx
push ecx
mov ecx, edi
fstp dword ptr [esp]
push 0
push 0
call near ptr sub_65da70
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 058Ch]
push 0
push 06Ch
add ecx, 0138h
call near ptr _ZN21CAEVehicleAudioEntity13AddAudioEventEif
test byte ptr [esi + 02Dh], 2
je short loc_6670b5
cmp ebp, 0FFFFFFFh
jbe short loc_6670b5
push 0
push 0
push 0
and ebp, 0FFFFh
cmp ebp, 0FFh
push 03F000000h
mov ecx, ebx
push 0
jae short loc_6670ae
push 070h
jmp short loc_6670b0
loc_6670ae:
push 074h
loc_6670b0:
call near ptr _ZN4CPed3SayEtjfhhh
loc_6670b5:
mov cx, word ptr [esp + 024h]
sub word ptr [esi + 02Ah], cx
mov ax, word ptr [esi + 02Ah]
xor ebx, ebx
cmp ax, bx
jg short loc_6670e2
xor edx, edx
mov dx, word ptr [esi + 02Ch]
mov word ptr [esi + 02Ah], 0BB8h
and edx, 0FFFDh
or edx, 4
mov word ptr [esi + 02Ch], dx
loc_6670e2:
mov eax, dword ptr [esp + 014h]
mov edi, dword ptr [esi + 024h]
mov ecx, eax
sub ecx, edi
cmp ecx, 03E8h
jbe near ptr loc_666e0f
mov ecx, dword ptr [esi + 0Ch]
mov dword ptr [esi + 024h], eax
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
mov edi, eax
mov al, byte ptr ds:[unk_96918a]
test al, al
je short loc_66711b
add dword ptr [edi + 0B8h], 2
jmp near ptr loc_6671b3
loc_66711b:
mov eax, dword ptr [edi + 0B8h]
cmp eax, 2
jl short loc_66714b
add eax, -2
push 040000000h
push 021h
mov dword ptr [edi + 0B8h], eax
call near ptr _ZN6CStats13IncrementStatEtf
mov eax, dword ptr [esp + 04Ch]
add esp, 8
inc word ptr [eax + 0756h]
jmp short loc_6671b3
loc_66714b:
mov dword ptr [edi + 0B8h], ebx
xor edx, edx
mov dx, word ptr [esi + 02Ch]
push ebx
mov word ptr [esi + 02Ah], bx
and edx, 0FFFDh
or edx, 4
mov word ptr [esi + 02Ch], dx
call near ptr _ZN9CMessages13ClearMessagesEh
add esp, 4
push offset aPros_06
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 07D0h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
push offset aPros_09
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 0BB8h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
loc_6671b3:
test byte ptr [esi + 02Dh], 8
jne near ptr loc_666e0f
push 2
mov ecx, edi
call near ptr _ZN11CPlayerInfo9AddHealthEi
mov eax, dword ptr [esi + 8]
pop ebp
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
loc_6671d3:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 01Ch], eax
xor eax, eax
mov ax, word ptr [esi + 02Ch]
and eax, 0FFFDh
or eax, 0801h
test bl, bl
mov word ptr [esi + 02Ch], ax
je short loc_66722c
cmp ebp, 01FFFFFFFh
jb short loc_667202
cmp word ptr [esi + 02Ah], 0BB8h
jge short loc_66726f
loc_667202:
or eax, 4
push offset aPros_09
mov ecx, offset TheText
mov word ptr [esi + 02Ch], ax
mov word ptr [esi + 02Ah], 0
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 0BB8h
jmp near ptr loc_666e06
loc_66722c:
cmp word ptr [esi + 02Ah], 0BB8h
jge short loc_66724e
pop ebp
or eax, 4
mov word ptr [esi + 02Ch], ax
mov eax, dword ptr [esi + 8]
pop edi
mov word ptr [esi + 02Ah], 0
pop esi
pop ebx
add esp, 030h
ret 4
loc_66724e:
push offset aPros_01
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push 1
push 1
push 0BB8h
push eax
call near ptr _ZN9CMessages10AddMessageEPKcPtjtb
add esp, 010h
loc_66726f:
mov eax, dword ptr [esi + 8]
pop ebp
pop edi
mov word ptr [esi + 02Ah], 01F40h
pop esi
pop ebx
add esp, 030h
ret 4
loc_667282:
mov ecx, dword ptr [esi + 0Ch]
mov eax, dword ptr [ecx + 058Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_667297
lea eax, [ecx + 030h]
jmp short loc_66729a
loc_667297:
add eax, 4
loc_66729a:
fld dword ptr [eax]
fsub dword ptr [esi + 010h]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 014h]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 018h]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86f85c]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
jne near ptr loc_666e10
or word ptr [esi + 02Ch], di
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebx
add esp, 030h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
