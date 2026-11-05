.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN8CAESound11SetPositionE7CVector:near
extern _ZN8CAESound18StopSoundAndForgetEv:near
extern fOne:byte
extern unk_85f104:byte
public _ZN22CAEFrontendAudioEntity16UpdateParametersEP8CAESounds
public loc_4dedd6
public loc_4dee10
public loc_4dee39
public loc_4dee70
public loc_4dee97
public loc_4deea5
public loc_4deed3
public loc_4deeed
public loc_4def02
public loc_4def0b
public loc_4def27
public loc_4def30
public loc_4def4c
.text segment byte public use32 'CODE'
_ZN22CAEFrontendAudioEntity16UpdateParametersEP8CAESounds:
sub esp, 0Ch
push ebp
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
test edi, edi
mov ebp, ecx
db 0Fh,084h,073h,01h,00h,00h ; je 0x4def27
mov eax, dword ptr [edi + 0Ch]
mov si, word ptr [esp + 020h]
add eax, -010h
cmp eax, 011h
db 0Fh,087h,043h,01h,00h,00h ; ja 0x4def0b
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x4def4c]
dd offset loc_4def4c
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x4def30]
dd offset loc_4def30
loc_4dedd6:
test si, si
jl near ptr loc_4def0b
cmp si, 015Eh
jg near ptr loc_4def0b
movsx ecx, si
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 0Ch], 0BDCCCCCDh
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85f104]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
jmp near ptr loc_4deea5
loc_4dee10:
test si, si
jl near ptr loc_4def0b
cmp si, 015Eh
jg near ptr loc_4def0b
movsx ecx, si
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 0Ch], 0BDCCCCCDh
fild dword ptr [esp + 020h]
jmp short loc_4dee97
loc_4dee39:
test si, si
jl near ptr loc_4def0b
cmp si, 015Eh
jg near ptr loc_4def0b
movsx ecx, si
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 0Ch], 03DCCCCCDh
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_85f104]
db 0DCh,0C0h ; fadd st(0), st(0)
fsub dword ptr ds:[fOne]
jmp short loc_4deea5
loc_4dee70:
test si, si
jl near ptr loc_4def0b
cmp si, 015Eh
jg near ptr loc_4def0b
movsx ecx, si
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 0Ch], 03DCCCCCDh
fild dword ptr [esp + 020h]
loc_4dee97:
fmul dword ptr ds:[unk_85f104]
db 0DCh,0C0h ; fadd st(0), st(0)
fsubr dword ptr ds:[fOne]
loc_4deea5:
mov eax, dword ptr [esp + 0Ch]
fstp dword ptr [esp + 014h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 020h]
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [edx + 4], ecx
mov ecx, edi
mov dword ptr [edx + 8], eax
call near ptr _ZN8CAESound11SetPositionE7CVector
jmp short loc_4def0b
loc_4deed3:
test si, si
jle short loc_4def0b
mov ecx, dword ptr [ebp + 090h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, 076Ch
cmp eax, ecx
jmp short loc_4def02
loc_4deeed:
test si, si
jle short loc_4def0b
mov edx, dword ptr [ebp + 094h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 064h
cmp eax, edx
loc_4def02:
jbe short loc_4def0b
mov ecx, edi
call near ptr _ZN8CAESound18StopSoundAndForgetEv
loc_4def0b:
cmp edi, dword ptr [ebp + 098h]
jne short loc_4def27
cmp si, -1
jne short loc_4def27
mov dword ptr [ebp + 098h], 0
mov byte ptr [ebp + 07Ch], 0
loc_4def27:
pop edi
pop esi
pop ebp
add esp, 0Ch
ret 8
loc_4def30:
dd offset loc_4deed3
dd offset loc_4dedd6
dd offset loc_4dee10
dd offset loc_4dee39
dd offset loc_4dee70
dd offset loc_4deeed
dd offset loc_4def0b
loc_4def4c:
db 00h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,01h,02h,03h,04h,06h
db 06h,05h,090h,090h
.text ends
end
