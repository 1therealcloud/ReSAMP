.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwV3dNormalize:near
extern _Xaxis:byte
extern _Yaxis:byte
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Zaxis:byte
extern _radToDeg:byte
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
extern sub_822394:near
extern unk_85991c:byte
extern unk_8d2e04:byte
extern unk_8d2e08:byte
extern unk_8d2e10:byte
extern unk_8d2e14:byte
extern unk_8d2e1c:byte
extern unk_8d2e20:byte
public _CameraElAzPosFromLTM
public loc_61996f
public loc_619988
public loc_619a42
public loc_619a57
public loc_619aa4
.text segment byte public use32 'CODE'
_CameraElAzPosFromLTM:
sub esp, 010h
mov eax, dword ptr [eax + 4]
push esi
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov esi, eax
lea ecx, [esi + 030h]
mov edx, dword ptr [ecx]
mov dword ptr [edi], edx
mov eax, dword ptr [ecx + 4]
mov dword ptr [edi + 4], eax
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edi + 8], ecx
fld dword ptr ds:[_Yaxis]
fmul dword ptr [esi + 020h]
add esp, 4
fld dword ptr ds:[unk_8d2e10]
fmul dword ptr [esi + 024h]
faddp st(1), st(0)
fld dword ptr ds:[unk_8d2e14]
fmul dword ptr [esi + 028h]
faddp st(1), st(0)
fst dword ptr [esp + 4]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_61996f
mov dword ptr [esp + 4], 03F800000h
jmp short loc_619988
loc_61996f:
fld dword ptr [esp + 4]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_619988
mov dword ptr [esp + 4], 0BF800000h
loc_619988:
fld dword ptr [esp + 4]
sub esp, 8
fstp qword ptr [esp]
call near ptr sub_822394
fmul dword ptr ds:[_radToDeg]
mov edx, dword ptr [esp + 020h]
lea eax, [esp + 010h]
push eax
fsubr dword ptr ds:[unk_85991c]
lea ecx, [esp + 014h]
push ecx
fstp dword ptr [edx]
fld dword ptr ds:[_Yaxis]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 018h]
fld dword ptr ds:[unk_8d2e10]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 01Ch]
fld dword ptr ds:[unk_8d2e14]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 020h]
fsub dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 024h]
fsub dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 028h]
fsub dword ptr [esp + 020h]
fstp dword ptr [esp + 020h]
call near ptr _RwV3dNormalize
fstp st(0)
fld dword ptr ds:[unk_8d2e1c]
add esp, 010h
fmul dword ptr [esp + 0Ch]
pop esi
fld dword ptr ds:[_Zaxis]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr ds:[unk_8d2e20]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_619a42
fstp st(0)
fld dword ptr ds:[fOne]
jmp short loc_619a57
loc_619a42:
fcom dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_619a57
fstp st(0)
fld dword ptr ds:[fMinusOne]
loc_619a57:
sub esp, 8
fstp qword ptr [esp]
call near ptr sub_822394
fmul dword ptr ds:[_radToDeg]
add esp, 8
fst dword ptr [ebx]
fld dword ptr ds:[unk_8d2e04]
fmul dword ptr [esp + 8]
fld dword ptr ds:[_Xaxis]
fmul dword ptr [esp + 4]
faddp st(1), st(0)
fld dword ptr ds:[unk_8d2e08]
fmul dword ptr [esp + 0Ch]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_619aa4
fchs
fstp dword ptr [ebx]
add esp, 010h
ret
loc_619aa4:
fstp st(0)
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
