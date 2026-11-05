.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZplRK7CMatrixS1_:near
extern _eh_handler_459b30:near
extern fOne:byte
extern sub_459350:near
extern unk_858eac:byte
public _ZN17CVehicleRecording21InterpolateInfoForCarEP8CVehicleP22CVehicleStateEachFramef
.text segment byte public use32 'CODE'
_ZN17CVehicleRecording21InterpolateInfoForCarEP8CVehicleP22CVehicleStateEachFramef:
push -1
push offset _eh_handler_459b30
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0E0h
push ebx
xor ebx, ebx
push esi
push edi
mov dword ptr [esp + 054h], ebx
mov dword ptr [esp + 058h], ebx
mov esi, dword ptr [esp + 0FCh]
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 060h]
mov dword ptr [esp + 0F8h], ebx
call near ptr _ZN7CMatrixC2ERKS_
mov edi, dword ptr [esp + 0100h]
lea eax, [esp + 014h]
push edi
push eax
mov byte ptr [esp + 0FCh], 1
call near ptr _ZN17CVehicleRecording20RestoreInfoForMatrixER7CMatrixP22CVehicleStateEachFrame
mov ecx, dword ptr [esp + 010Ch]
add esp, 8
push ecx
lea ecx, [esp + 018h]
call near ptr sub_459350
fld dword ptr [esp + 044h]
fmul dword ptr [esp + 0104h]
lea ecx, [esp + 05Ch]
fstp dword ptr [esp + 044h]
fld dword ptr [esp + 048h]
fmul dword ptr [esp + 0104h]
fstp dword ptr [esp + 048h]
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 0104h]
fstp dword ptr [esp + 04Ch]
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 0104h]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
push edx
call near ptr sub_459350
fld dword ptr [esp + 0Ch]
fmul dword ptr [esp + 08Ch]
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 018h]
fstp dword ptr [esp + 090h]
push ecx
fld dword ptr [esp + 014h]
lea edx, [esp + 0ACh]
fmul dword ptr [esp + 098h]
push edx
fstp dword ptr [esp + 09Ch]
fld dword ptr [esp + 018h]
fmul dword ptr [esp + 0A0h]
fstp dword ptr [esp + 0A0h]
call near ptr _ZplRK7CMatrixS1_
add esp, 0Ch
mov ecx, dword ptr [esi + 014h]
push eax
mov byte ptr [esp + 0F8h], 2
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 0A4h]
mov byte ptr [esp + 0F4h], 1
call near ptr _ZN7CMatrixD2Ev
movsx eax, word ptr [edi + 4]
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fmul dword ptr [esp + 0104h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi + 044h]
faddp st(1), st(0)
fstp dword ptr [esi + 044h]
movsx ecx, word ptr [edi + 6]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fmul dword ptr [esp + 0104h]
lea ecx, [esp + 05Ch]
fld dword ptr [esp + 0Ch]
mov byte ptr [esp + 0F4h], bl
fmul dword ptr [esi + 048h]
faddp st(1), st(0)
fstp dword ptr [esi + 048h]
movsx edx, word ptr [edi + 8]
mov dword ptr [esp + 010h], edx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858eac]
fmul dword ptr [esp + 0104h]
fld dword ptr [esp + 0Ch]
fmul dword ptr [esi + 04Ch]
faddp st(1), st(0)
fstp dword ptr [esi + 04Ch]
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 014h]
mov dword ptr [esp + 0F4h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov ecx, dword ptr [esp + 0ECh]
pop edi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0ECh
ret
db 090h,090h,090h
.text ends
end
