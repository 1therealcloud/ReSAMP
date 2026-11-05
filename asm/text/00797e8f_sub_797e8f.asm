.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z:near
extern _tolower:near
extern aAsm:byte
extern aAsm_fragment:byte
extern aAuto:byte
extern aBool:byte
extern aBreak:byte
extern aCase:byte
extern aCatch:byte
extern aChar:byte
extern aClass:byte
extern aColumn_major:byte
extern aCompile:byte
extern aCompile_fragme:byte
extern aConst_0:byte
extern aConst_cast:byte
extern aContinue:byte
extern aDecl:byte
extern aDefault_0:byte
extern aDelete:byte
extern aDo:byte
extern aDouble:byte
extern aDynamic_cast:byte
extern aElse:byte
extern aEnum:byte
extern aExplicit:byte
extern aExtern:byte
extern aFalse:byte
extern aFloat:byte
extern aFor:byte
extern aFriend:byte
extern aGoto:byte
extern aHalf:byte
extern aIf:byte
extern aIn:byte
extern aInline:byte
extern aInout:byte
extern aInt:byte
extern aLong:byte
extern aMatrix:byte
extern aMutable:byte
extern aNamespace:byte
extern aNew:byte
extern aOperator:byte
extern aOut:byte
extern aPass:byte
extern aPixelfragment:byte
extern aPixelshader:byte
extern aPrivate:byte
extern aProtected:byte
extern aPublic:byte
extern aRegister:byte
extern aReinterpret_ca:byte
extern aReturn:byte
extern aRow_major:byte
extern aSampler:byte
extern aSampler1d:byte
extern aSampler2d:byte
extern aSampler3d:byte
extern aSampler_state:byte
extern aSamplercube:byte
extern aShared:byte
extern aShort:byte
extern aSigned:byte
extern aSizeof:byte
extern aStatic:byte
extern aStatic_cast:byte
extern aString:byte
extern aStruct:byte
extern aSwitch:byte
extern aTechnique:byte
extern aTemplate:byte
extern aTexture:byte
extern aTexture1d:byte
extern aTexture2d:byte
extern aTexture3d:byte
extern aTexturecube:byte
extern aThis:byte
extern aThrow:byte
extern aTrue:byte
extern aTry:byte
extern aTypedef:byte
extern aTypename:byte
extern aUniform:byte
extern aUnion:byte
extern aUnsigned:byte
extern aUsing:byte
extern aVector:byte
extern aVertexfragment:byte
extern aVertexshader:byte
extern aVirtual:byte
extern aVoid:byte
extern aVolatile:byte
extern aWhile:byte
extern strcasecmp:near
extern sub_79665b:near
public sub_797e8f
public loc_797ea9
public loc_797eb6
public loc_797ec3
public loc_797eca
public loc_797ecd
public loc_797ed3
public loc_797ee0
public loc_797f16
public loc_797f1d
public loc_797f24
public loc_797f2b
public loc_797f32
public loc_797f4c
public loc_797f56
public loc_797f60
public loc_797f6a
public loc_797f99
public loc_797fa3
public loc_797fad
public loc_797fb7
public loc_797fc1
public loc_797fcb
public loc_797fd5
public loc_797fdf
public loc_797fe9
public loc_797ff3
public loc_797ffd
public loc_798016
public loc_798043
public loc_79805d
public loc_798062
public loc_798064
public loc_798071
public loc_7980c0
public loc_798129
public loc_798143
public loc_79815d
public loc_798177
public loc_798195
public loc_7981d9
public loc_7981f2
public loc_7981fe
public loc_798218
public loc_79825e
public loc_798278
public loc_798292
public loc_7982ac
public loc_7982b8
public loc_7982c2
public loc_7982e0
public loc_7982fa
public loc_798314
public loc_79832e
public loc_798348
public loc_798366
public loc_79836b
public loc_798372
public loc_79838c
public loc_798398
public loc_7983b8
public loc_7983d2
public loc_7983d7
public loc_7983de
public loc_7983f8
public loc_79845b
public loc_798475
public loc_7984a3
public loc_7984c1
public loc_7984db
public loc_7984f5
public loc_79850f
public loc_798529
public loc_798543
public loc_79855f
public loc_7985b2
public loc_7985df
public loc_7985f8
public loc_798632
public loc_798660
public loc_79867a
public loc_798694
public loc_7986ae
public loc_7986f0
public loc_79871e
public loc_798759
public loc_798773
public loc_79879d
public loc_7987b7
public loc_7987d1
public loc_7987e1
public loc_7987eb
public loc_798805
public loc_79881f
public loc_798846
public loc_798864
public loc_798881
public loc_79889e
public loc_7988bb
public loc_7988e1
public loc_7988eb
public loc_798923
.text segment byte public use32 'CODE'
sub_797e8f:
push ecx
push ebx
push ebp
push esi
mov ebp, ecx
mov ecx, dword ptr [ebp + 4]
push edi
lea esi, [ebp + 020h]
push esi
call near ptr ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z
test eax, eax
db 07Ch,01Dh ; jl 0x797ec3
push 0Dh
pop ebx
loc_797ea9:
mov eax, dword ptr [esi]
cmp eax, ebx
db 077h,07h ; ja 0x797eb6
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7988eb]
dd offset loc_7988eb
loc_797eb6:
mov ecx, dword ptr [ebp + 4]
push esi
call near ptr ?GetToken@CPreProcessor@D3DXShader@@QAEJPAUD3DXTOKEN@2@@Z
test eax, eax
db 07Dh,0E6h ; jge 0x797ea9
loc_797ec3:
mov dword ptr [ebp + 040h], 1
loc_797eca:
or eax, 0FFFFFFFFh
loc_797ecd:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
loc_797ed3:
mov al, byte ptr [ebp + 029h]
test al, al
jne short loc_797ee0
movsx eax, byte ptr [ebp + 028h]
jmp short loc_797ecd
loc_797ee0:
cmp byte ptr [ebp + 02Ah], 0
db 0Fh,085h,0F7h,08h,00h,00h ; jne 0x7987e1
cmp al, 03Dh
jne short loc_797f6a
movsx eax, byte ptr [ebp + 028h]
cmp eax, 02Dh
jg short loc_797f32
je short loc_797f2b
sub eax, 021h
je short loc_797f24
sub eax, 4
je short loc_797f1d
sub eax, 5
je short loc_797f16
dec eax
db 0Fh,085h,0D2h,08h,00h,00h ; jne 0x7987e1
mov eax, 0142h
jmp short loc_797ecd
loc_797f16:
mov eax, 013Fh
jmp short loc_797ecd
loc_797f1d:
mov eax, 0141h
jmp short loc_797ecd
loc_797f24:
mov eax, 013Ch
jmp short loc_797ecd
loc_797f2b:
mov eax, 0143h
jmp short loc_797ecd
loc_797f32:
sub eax, 02Fh
je short loc_797f60
sub eax, ebx
je short loc_797f56
dec eax
je short loc_797f4c
dec eax
db 0Fh,085h,09Ch,08h,00h,00h ; jne 0x7987e1
mov eax, 013Ah
jmp short loc_797ecd
loc_797f4c:
mov eax, 013Bh
jmp near ptr loc_797ecd
loc_797f56:
mov eax, 0139h
jmp near ptr loc_797ecd
loc_797f60:
mov eax, 0140h
jmp near ptr loc_797ecd
loc_797f6a:
mov cl, byte ptr [ebp + 028h]
db 03Ah,0C8h ; cmp cl, al
db 0Fh,085h,06Ch,08h,00h,00h ; jne 0x7987e1
movsx eax, cl
sub eax, 026h
je short loc_797fad
sub eax, 5
je short loc_797fa3
dec eax
dec eax
je short loc_797f99
sub eax, 04Fh
db 0Fh,085h,052h,08h,00h,00h ; jne 0x7987e1
mov eax, 013Eh
jmp near ptr loc_797ecd
loc_797f99:
mov eax, 0138h
jmp near ptr loc_797ecd
loc_797fa3:
mov eax, 0137h
jmp near ptr loc_797ecd
loc_797fad:
mov eax, 013Dh
jmp near ptr loc_797ecd
loc_797fb7:
mov eax, 0144h
jmp near ptr loc_797ecd
loc_797fc1:
mov eax, 0145h
jmp near ptr loc_797ecd
loc_797fcb:
mov eax, 0146h
jmp near ptr loc_797ecd
loc_797fd5:
mov eax, 0147h
jmp near ptr loc_797ecd
loc_797fdf:
mov eax, 0148h
jmp near ptr loc_797ecd
loc_797fe9:
mov eax, 0149h
jmp near ptr loc_797ecd
loc_797ff3:
mov eax, 014Ah
jmp near ptr loc_797ecd
loc_797ffd:
mov eax, dword ptr [ebp + 028h]
movsx ecx, byte ptr [eax]
mov dword ptr [esp + 010h], ecx
add ecx, -061h
cmp ecx, 016h
db 077h,062h ; ja 0x798071
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x798923]
dd offset loc_798923
loc_798016:
push 5
mov edi, offset aAuto
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
mov esi, eax
mov edi, offset aAsm_fragment
mov ecx, ebx
xor eax, eax
repe cmpsb
jne short loc_798071
mov eax, 0102h
db 0E9h,08Ah,0FEh,0FFh,0FFh ; jmp 0x797ecd
loc_798043:
push 5
mov edi, offset aBool
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79805d
mov eax, 0103h
db 0E9h,070h,0FEh,0FFh,0FFh ; jmp 0x797ecd
loc_79805d:
mov edi, offset aBreak
loc_798062:
push 6
loc_798064:
mov esi, eax
pop ecx
xor eax, eax
repe cmpsb
je near ptr loc_7987e1
loc_798071:
push dword ptr [esp + 010h]
call near ptr _tolower
cmp eax, 061h
pop ecx
je near ptr loc_79889e
cmp eax, 064h
je near ptr loc_798881
cmp eax, 070h
je near ptr loc_798864
cmp eax, 074h
jne near ptr loc_7988bb
push offset aTechnique
push dword ptr [ebp + 028h]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne near ptr loc_7988bb
mov eax, 0128h
db 0E9h,0Dh,0FEh,0FFh,0FFh ; jmp 0x797ecd
loc_7980c0:
push 5
mov edi, offset aCase
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 6
mov edi, offset aCatch
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 5
mov edi, offset aChar
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 6
mov edi, offset aClass
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aColumn_major
mov esi, eax
mov ecx, ebx
xor edx, edx
repe cmpsb
jne short loc_798129
mov eax, 0104h
db 0E9h,0A4h,0FDh,0FFh,0FFh ; jmp 0x797ecd
loc_798129:
push 8
mov edi, offset aCompile
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798143
mov eax, 0105h
db 0E9h,08Ah,0FDh,0FFh,0FFh ; jmp 0x797ecd
loc_798143:
push 011h
mov edi, offset aCompile_fragme
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79815d
mov eax, 0106h
db 0E9h,070h,0FDh,0FFh,0FFh ; jmp 0x797ecd
loc_79815d:
push 6
mov edi, offset aConst_0
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798177
mov eax, 0107h
db 0E9h,056h,0FDh,0FFh,0FFh ; jmp 0x797ecd
loc_798177:
push 0Bh
mov edi, offset aConst_cast
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aContinue
jmp near ptr loc_7983d7
loc_798195:
push 8
mov edi, offset aDefault_0
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 7
pop edx
mov edi, offset aDelete
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
je near ptr loc_7987e1
push 3
mov edi, offset aDo
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
jne short loc_7981d9
mov eax, 010Ah
db 0E9h,0F4h,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_7981d9:
mov ecx, edx
mov edi, offset aDouble
mov esi, eax
xor edx, edx
repe cmpsb
jne short loc_7981f2
mov eax, 0109h
db 0E9h,0DBh,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_7981f2:
mov edi, offset aDynamic_cast
push 0Dh
jmp near ptr loc_798064
loc_7981fe:
push 5
mov edi, offset aElse
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798218
mov eax, 010Bh
db 0E9h,0B5h,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_798218:
push 5
mov edi, offset aEnum
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 9
mov edi, offset aExplicit
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
mov esi, eax
push 7
mov edi, offset aExtern
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 010Ch
db 0E9h,06Fh,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_79825e:
push 6
mov edi, offset aFalse
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798278
mov eax, 010Dh
db 0E9h,055h,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_798278:
push 6
mov edi, offset aFloat
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798292
mov eax, 010Eh
db 0E9h,03Bh,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_798292:
push 4
mov edi, offset aFor
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7982ac
mov eax, 010Fh
db 0E9h,021h,0FCh,0FFh,0FFh ; jmp 0x797ecd
loc_7982ac:
mov edi, offset aFriend
push 7
jmp near ptr loc_798064
loc_7982b8:
mov edi, offset aGoto
jmp near ptr loc_79836b
loc_7982c2:
mov esi, eax
push 5
mov edi, offset aHalf
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 0110h
db 0E9h,0EDh,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_7982e0:
push 3
mov edi, offset aIf
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7982fa
mov eax, 0111h
db 0E9h,0D3h,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_7982fa:
push 3
mov edi, offset aIn
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798314
mov eax, 0112h
db 0E9h,0B9h,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_798314:
push 7
mov edi, offset aInline
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79832e
mov eax, 0113h
db 0E9h,09Fh,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_79832e:
push 6
mov edi, offset aInout
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798348
mov eax, 0114h
db 0E9h,085h,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_798348:
mov esi, eax
push 4
mov edi, offset aInt
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 0115h
db 0E9h,067h,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_798366:
mov edi, offset aLong
loc_79836b:
push 5
jmp near ptr loc_798064
loc_798372:
push 7
mov edi, offset aMatrix
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79838c
mov eax, 0116h
db 0E9h,041h,0FBh,0FFh,0FFh ; jmp 0x797ecd
loc_79838c:
mov edi, offset aMutable
push 8
jmp near ptr loc_798064
loc_798398:
push 0Ah
mov edi, offset aNamespace
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aNew
push 4
jmp near ptr loc_798064
loc_7983b8:
push 4
mov edi, offset aOut
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7983d2
mov eax, 0117h
db 0E9h,0FBh,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_7983d2:
mov edi, offset aOperator
loc_7983d7:
push 9
jmp near ptr loc_798064
loc_7983de:
push 0Eh
mov edi, offset aPixelfragment
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7983f8
mov eax, 0119h
db 0E9h,0D5h,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_7983f8:
push 8
mov edi, offset aPrivate
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 0Ah
mov edi, offset aProtected
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 7
mov edi, offset aPublic
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
cmp dword ptr [ebp + 048h], edx
je near ptr loc_798071
mov esi, eax
push 0Ch
mov edi, offset aPixelshader
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 011Ah
db 0E9h,072h,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_79845b:
push 9
mov edi, offset aRegister
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798475
mov eax, 011Bh
db 0E9h,058h,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_798475:
push 011h
mov edi, offset aReinterpret_ca
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 0Ah
mov edi, offset aRow_major
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7984a3
mov eax, 011Dh
db 0E9h,02Ah,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_7984a3:
mov esi, eax
push 7
mov edi, offset aReturn
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 011Ch
db 0E9h,0Ch,0FAh,0FFh,0FFh ; jmp 0x797ecd
loc_7984c1:
push 0Ah
mov edi, offset aSampler1d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7984db
mov eax, 011Fh
db 0E9h,0F2h,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_7984db:
push 0Ah
mov edi, offset aSampler2d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7984f5
mov eax, 0120h
db 0E9h,0D8h,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_7984f5:
push 0Ah
mov edi, offset aSampler3d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79850f
mov eax, 0121h
db 0E9h,0BEh,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_79850f:
push 0Ch
mov edi, offset aSamplercube
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798529
mov eax, 0122h
db 0E9h,0A4h,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_798529:
push 0Eh
mov edi, offset aSampler_state
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798543
mov eax, 0123h
db 0E9h,08Ah,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_798543:
push 7
pop edx
mov edi, offset aShared
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_79855f
mov eax, 0124h
db 0E9h,06Eh,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_79855f:
push 6
mov edi, offset aShort
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aSigned
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aSizeof
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aStatic
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_7985b2
mov eax, 0125h
db 0E9h,01Bh,0F9h,0FFh,0FFh ; jmp 0x797ecd
loc_7985b2:
push 0Ch
mov edi, offset aStatic_cast
mov esi, eax
pop ecx
xor ebx, ebx
repe cmpsb
je near ptr loc_7987e1
mov edi, offset aString
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_7985df
mov eax, 0126h
db 0E9h,0EEh,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_7985df:
mov edi, offset aStruct
mov esi, eax
mov ecx, edx
xor ebx, ebx
repe cmpsb
jne short loc_7985f8
mov eax, 0127h
db 0E9h,0D5h,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_7985f8:
mov ecx, edx
mov edi, offset aSwitch
mov esi, eax
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
cmp dword ptr [ebp + 048h], edx
je near ptr loc_798071
mov esi, eax
push 8
mov edi, offset aSampler
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 011Eh
db 0E9h,09Bh,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_798632:
push 9
mov edi, offset aTemplate
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 0Ah
mov edi, offset aTexture1d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798660
mov eax, 012Ah
db 0E9h,06Dh,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_798660:
push 0Ah
mov edi, offset aTexture2d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79867a
mov eax, 012Bh
db 0E9h,053h,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_79867a:
push 0Ah
mov edi, offset aTexture3d
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798694
mov eax, 012Ch
db 0E9h,039h,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_798694:
push 0Ch
mov edi, offset aTexturecube
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7986ae
mov eax, 012Dh
db 0E9h,01Fh,0F8h,0FFh,0FFh ; jmp 0x797ecd
loc_7986ae:
push 5
mov edi, offset aThis
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 6
mov edi, offset aThrow
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 5
mov edi, offset aTrue
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7986f0
mov eax, 012Eh
db 0E9h,0DDh,0F7h,0FFh,0FFh ; jmp 0x797ecd
loc_7986f0:
push 4
mov edi, offset aTry
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
push 8
mov edi, offset aTypedef
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79871e
mov eax, 012Fh
db 0E9h,0AFh,0F7h,0FFh,0FFh ; jmp 0x797ecd
loc_79871e:
push 9
mov edi, offset aTypename
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je near ptr loc_7987e1
cmp dword ptr [ebp + 048h], edx
je near ptr loc_798071
mov esi, eax
push 8
mov edi, offset aTexture
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 0129h
db 0E9h,074h,0F7h,0FFh,0FFh ; jmp 0x797ecd
loc_798759:
push 8
mov edi, offset aUniform
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798773
mov eax, 0130h
db 0E9h,05Ah,0F7h,0FFh,0FFh ; jmp 0x797ecd
loc_798773:
push 6
mov edi, offset aUnion
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je short loc_7987e1
push 9
mov edi, offset aUnsigned
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
je short loc_7987e1
mov edi, offset aUsing
jmp near ptr loc_798062
loc_79879d:
push 7
mov edi, offset aVector
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7987b7
mov eax, 0131h
db 0E9h,016h,0F7h,0FFh,0FFh ; jmp 0x797ecd
loc_7987b7:
push 0Fh
mov edi, offset aVertexfragment
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7987d1
mov eax, 0132h
db 0E9h,0FCh,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_7987d1:
push 8
mov edi, offset aVirtual
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_7987eb
loc_7987e1:
mov eax, 014Eh
db 0E9h,0E2h,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_7987eb:
push 5
mov edi, offset aVoid
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_798805
mov eax, 0134h
db 0E9h,0C8h,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_798805:
push 9
mov edi, offset aVolatile
mov esi, eax
pop ecx
xor edx, edx
repe cmpsb
jne short loc_79881f
mov eax, 0135h
db 0E9h,0AEh,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_79881f:
cmp dword ptr [ebp + 048h], 0
je near ptr loc_798071
mov esi, eax
mov edi, offset aVertexshader
mov ecx, ebx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 0133h
db 0E9h,087h,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_798846:
mov esi, eax
push 6
mov edi, offset aWhile
pop ecx
xor eax, eax
repe cmpsb
jne near ptr loc_798071
mov eax, 0136h
db 0E9h,069h,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_798864:
push offset aPass
push dword ptr [ebp + 028h]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7988bb
mov eax, 0118h
db 0E9h,04Ch,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_798881:
push offset aDecl
push dword ptr [ebp + 028h]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7988bb
mov eax, 0108h
db 0E9h,02Fh,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_79889e:
push offset aAsm
push dword ptr [ebp + 028h]
call near ptr strcasecmp
test eax, eax
pop ecx
pop ecx
jne short loc_7988bb
mov eax, 0101h
db 0E9h,012h,0F6h,0FFh,0FFh ; jmp 0x797ecd
loc_7988bb:
xor ecx, ecx
push ecx
push ecx
push ecx
push dword ptr [ebp + 0Ch]
lea eax, [ebp + 020h]
push ecx
push ecx
push eax
push ecx
mov ecx, ebp
call near ptr sub_79665b
neg eax
sbb eax, eax
neg eax
add eax, 014Ch
db 0E9h,0ECh,0F5h,0FFh,0FFh ; jmp 0x797ecd
loc_7988e1:
mov eax, 014Bh
db 0E9h,0E2h,0F5h,0FFh,0FFh ; jmp 0x797ecd
loc_7988eb:
dd offset loc_7987e1
dd offset loc_797ed3
dd offset loc_797fb7
dd offset loc_797fc1
dd offset loc_797fcb
dd offset loc_797fd5
dd offset loc_797fdf
dd offset loc_797fe9
dd offset loc_797ff3
dd offset loc_797ffd
dd offset loc_7988e1
dd offset loc_797eb6
dd offset loc_797eb6
dd offset loc_797eca
loc_798923:
dd offset loc_798016
dd offset loc_798043
dd offset loc_7980c0
dd offset loc_798195
dd offset loc_7981fe
dd offset loc_79825e
dd offset loc_7982b8
dd offset loc_7982c2
dd offset loc_7982e0
dd offset loc_798071
dd offset loc_798071
dd offset loc_798366
dd offset loc_798372
dd offset loc_798398
dd offset loc_7983b8
dd offset loc_7983de
dd offset loc_798071
dd offset loc_79845b
dd offset loc_7984c1
dd offset loc_798632
dd offset loc_798759
dd offset loc_79879d
dd offset loc_798846
.text ends
end
