.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE:byte
extern _ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE:byte
extern _ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE:byte
extern dummy_5EFF50:near
extern dummy_5EFFA0:near
extern sub_4e37f0:near
extern sub_4e3a00:near
extern unk_859600:byte
extern unk_b6140c:byte
extern unk_b61410:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public sub_4e50e0
public loc_4e50f2
public loc_4e51c7
public loc_4e51d3
public loc_4e51d6
public loc_4e521b
public loc_4e5227
public loc_4e522a
public loc_4e528d
.text segment byte public use32 'CODE'
sub_4e50e0:
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity20s_bAllSpeechDisabledE]
sub esp, 018h
test al, al
je short loc_4e50f2
xor al, al
add esp, 018h
ret
loc_4e50f2:
push ebx
mov ebx, dword ptr [esp + 020h]
mov al, byte ptr [ebx + 032Eh]
test al, al
push esi
push edi
jne near ptr loc_4e528d
mov al, byte ptr [ebx + 032Dh]
test al, al
jne near ptr loc_4e528d
mov edi, dword ptr [esp + 02Ch]
mov al, byte ptr [edi + 032Eh]
test al, al
jne near ptr loc_4e528d
mov al, byte ptr [edi + 032Dh]
test al, al
jne near ptr loc_4e528d
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE]
test al, al
jne near ptr loc_4e528d
mov al, byte ptr ds:[_ZN23CAEPedSpeechAudioEntity30s_bPlayerConversationHappeningE]
test al, al
jne near ptr loc_4e528d
mov eax, dword ptr [ebx + 0294h]
lea ecx, [ebx + 0294h]
push ebp
lea esi, [edi + 0294h]
call dword ptr [eax + 010h]
mov edx, dword ptr [esi]
mov ecx, esi
mov bp, ax
call dword ptr [edx + 010h]
cmp bp, ax
pop ebp
je near ptr loc_4e528d
mov ecx, ebx
call near ptr dummy_5EFFA0
test al, al
je near ptr loc_4e528d
mov ecx, edi
call near ptr dummy_5EFFA0
test al, al
je near ptr loc_4e528d
mov ecx, ebx
call near ptr dummy_5EFF50
test al, al
jne near ptr loc_4e528d
mov ecx, edi
call near ptr dummy_5EFF50
test al, al
jne near ptr loc_4e528d
mov esi, dword ptr ds:[unk_b6f03c]
test esi, esi
lea ecx, [esi + 030h]
jne short loc_4e51c7
mov ecx, offset unk_b6f02c
loc_4e51c7:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_4e51d3
add eax, 030h
jmp short loc_4e51d6
loc_4e51d3:
lea eax, [ebx + 4]
loc_4e51d6:
push ecx
push eax
lea eax, [esp + 020h]
push eax
call near ptr CVector__Sub
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 018h], ecx
add esp, 0Ch
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859600]
fnstsw ax
test ah, 041h
je short loc_4e528d
test esi, esi
lea ecx, [esi + 030h]
jne short loc_4e521b
mov ecx, offset unk_b6f02c
loc_4e521b:
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_4e5227
add eax, 030h
jmp short loc_4e522a
loc_4e5227:
lea eax, [edi + 4]
loc_4e522a:
push ecx
push eax
lea ecx, [esp + 020h]
push ecx
call near ptr CVector__Sub
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 01Ch], ecx
add esp, 0Ch
lea ecx, [esp + 0Ch]
mov dword ptr [esp + 014h], edx
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859600]
fnstsw ax
test ah, 041h
je short loc_4e528d
call near ptr sub_4e37f0
test al, al
je short loc_4e528d
mov byte ptr ds:[_ZN23CAEPedSpeechAudioEntity27s_bPedConversationHappeningE], 1
mov dword ptr ds:[unk_b61410], ebx
mov dword ptr ds:[unk_b6140c], edi
call near ptr sub_4e3a00
pop edi
pop esi
mov al, 1
pop ebx
add esp, 018h
ret
loc_4e528d:
pop edi
pop esi
xor al, al
pop ebx
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
