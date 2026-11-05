.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12CrossProductRK7CVectorS1_:near
extern unk_859bcc:byte
public _ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame:
sub esp, 018h
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 028h]
movsx eax, byte ptr [edi + 0Ah]
mov dword ptr [esp + 028h], eax
lea eax, [esi + 010h]
push eax
fild dword ptr [esp + 02Ch]
push esi
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi]
movsx ecx, byte ptr [edi + 0Bh]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 4]
movsx edx, byte ptr [edi + 0Ch]
mov dword ptr [esp + 030h], edx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 8]
movsx ecx, byte ptr [edi + 0Dh]
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [eax]
movsx edx, byte ptr [edi + 0Eh]
mov dword ptr [esp + 030h], edx
lea edx, [esp + 01Ch]
push edx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 014h]
movsx ecx, byte ptr [edi + 0Fh]
mov dword ptr [esp + 034h], ecx
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_859bcc]
fstp dword ptr [esi + 018h]
call near ptr _Z12CrossProductRK7CVectorS1_
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 020h], ecx
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 028h], eax
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esi + 030h], ecx
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [edi + 018h]
add esp, 0Ch
mov dword ptr [esi + 034h], edx
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edi + 01Ch]
pop edi
mov dword ptr [esi + 038h], eax
pop esi
add esp, 018h
ret
.text ends
end
